#!/usr/bin/env python3
"""
verify_patch.py — Offline ABI validator & ARMv7 machine-code simulator for
Sony A6000 (ILCE-6000) v3.21 ISO AUTO Min. SS RAM-only kernel module.

Verifies:
  1. ELF32 ARM EABI5 header, sections, relocations, vermagic, __this_module, __param
     (including custom param_ops_ui -> ui_set/ui_get) of patch/iso_min_ss.ko against
     vmlinux.bin and liro.ko.
  2. All undefined symbols exist in vmlinux.bin's __ksymtab.
  3. Exact av-cam.bin v3.21 signatures (ORIL magic, stock 0x438df240 bytes, veneer disasm).
  4. Executes the ACTUAL assembled ARMv7 machine code of hook_get_min_ss, ui_get,
     and ui_set from patch/iso_min_ss.ko against Sony's real 27-entry focal-length
     table read from av-cam.bin (0x43bf4340), verifying all modes, eligibility tracking,
     presets, fixed speeds, clamping, stack invariants, toggle memory, and 39-stop
     dial stepping across the full 57-entry ordered table.
"""

import math
import os
import struct
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
KO_PATH = os.path.join(ROOT, "patch", "iso_min_ss.ko")
AVCAM_PATH = os.path.join(
    ROOT,
    "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/"
    "nflasha3_unpacked_unpacked/av-cam.bin",
)
VMLINUX_PATH = os.path.join(
    ROOT,
    "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/"
    "nflasha3_unpacked_unpacked/vmlinux.bin",
)
LIRO_PATH = os.path.join(
    ROOT,
    "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/"
    "nflasha15_unpacked_unpacked/kmod/liro.ko",
)

AVCAM_BASE = 0x43541000
VMLINUX_BASE = 0x40038000
FL_TABLE_VA = 0x43BF4340
HOOK_VA = 0x438DF240
HOOK_CONT = 0x438DF249
GET_MODE = 0x43B21A2F
FL_TO_TV = 0x43830181


def apex_to_str(tv):
    """Format E-mount APEX Tv (0x1000 = 1s, +0x100 = 1 EV faster) as shutter speed."""
    ev = (tv - 0x1000) / 256.0
    sec = 2.0 ** (-ev)
    if sec >= 0.95:
        return f'{sec:.1f}"'
    return f"1/{round(1.0 / sec)}s"


def parse_elf32(path):
    with open(path, "rb") as f:
        buf = f.read()
    e_ident = buf[:16]
    assert e_ident[:4] == b"\x7fELF" and e_ident[4] == 1 and e_ident[5] == 1
    (
        e_type,
        e_machine,
        e_version,
        e_entry,
        e_phoff,
        e_shoff,
        e_flags,
        e_ehsize,
        e_phentsize,
        e_phnum,
        e_shentsize,
        e_shnum,
        e_shstrndx,
    ) = struct.unpack_from("<HHIIIIIHHHHHH", buf, 16)
    shdrs = []
    for i in range(e_shnum):
        off = e_shoff + i * e_shentsize
        fields = struct.unpack_from("<IIIIIIIIII", buf, off)
        shdrs.append(
            {
                "idx": i,
                "name_off": fields[0],
                "type": fields[1],
                "flags": fields[2],
                "addr": fields[3],
                "offset": fields[4],
                "size": fields[5],
                "link": fields[6],
                "info": fields[7],
                "addralign": fields[8],
                "entsize": fields[9],
            }
        )
    shstr = buf[shdrs[e_shstrndx]["offset"] : shdrs[e_shstrndx]["offset"] + shdrs[e_shstrndx]["size"]]
    sections = {}
    for s in shdrs:
        end = shstr.index(b"\x00", s["name_off"])
        s["name"] = shstr[s["name_off"] : end].decode("ascii")
        s["data"] = buf[s["offset"] : s["offset"] + s["size"]] if s["type"] != 8 else b""
        sections[s["name"]] = s

    sym_s = sections[".symtab"]
    str_s = sections[".strtab"]["data"]
    syms = []
    sym_by_name = {}
    for i in range(0, sym_s["size"], 16):
        st_name, st_value, st_size, st_info, st_other, st_shndx = struct.unpack_from(
            "<IIIBBH", sym_s["data"], i
        )
        end = str_s.index(b"\x00", st_name)
        name = str_s[st_name:end].decode("ascii")
        rec = {
            "idx": i // 16,
            "name": name,
            "value": st_value,
            "size": st_size,
            "bind": st_info >> 4,
            "type": st_info & 0xF,
            "shndx": st_shndx,
        }
        syms.append(rec)
        if name:
            sym_by_name[name] = rec
    return {
        "buf": buf,
        "header": {"type": e_type, "machine": e_machine, "flags": e_flags},
        "shdrs": shdrs,
        "sections": sections,
        "syms": syms,
        "sym_by_name": sym_by_name,
    }


def check_elf_and_abi():
    print("[1/4] Verifying ELF32 ARMv7 Kernel Module ABI against liro.ko & vmlinux.bin...")
    ko = parse_elf32(KO_PATH)
    liro = parse_elf32(LIRO_PATH)
    with open(VMLINUX_PATH, "rb") as f:
        vm = f.read()

    assert ko["header"] == {"type": 1, "machine": 40, "flags": 0x05000000}, f"Bad ELF header: {ko['header']}"
    assert ko["header"] == liro["header"], "ELF header mismatch with liro.ko"

    ko_modinfo = ko["sections"][".modinfo"]["data"].split(b"\x00")
    liro_modinfo = liro["sections"][".modinfo"]["data"].split(b"\x00")
    ko_vm = [x for x in ko_modinfo if x.startswith(b"vermagic=")][0]
    liro_vm = [x for x in liro_modinfo if x.startswith(b"vermagic=")][0]
    assert ko_vm == liro_vm, f"vermagic mismatch: {ko_vm!r} != {liro_vm!r}"
    assert b"license=GPL" in ko_modinfo
    vm_str = ko_vm.split(b"=", 1)[1] + b"\x00"
    assert vm.find(vm_str) >= 0, f"vermagic {vm_str!r} not found in vmlinux.bin"
    print(f"  OK  vermagic exact match: {ko_vm.decode()!r}")

    tm = ko["sections"][".gnu.linkonce.this_module"]
    liro_tm = liro["sections"][".gnu.linkonce.this_module"]
    assert tm["size"] == liro_tm["size"] == 0x12C, f"__this_module size {tm['size']:#x} != 0x12c"
    assert tm["data"][0x0C:0x17] == b"iso_min_ss\x00"
    tm_rels = ko["sections"][".rel.gnu.linkonce.this_module"]["data"]
    assert len(tm_rels) == 16
    r0_off, r0_info, r1_off, r1_info = struct.unpack("<IIII", tm_rels)
    assert r0_off == 0xBC and (r0_info & 0xFF) == 2 and ko["syms"][r0_info >> 8]["name"] == "init_module"
    assert r1_off == 0x124 and (r1_info & 0xFF) == 2 and ko["syms"][r1_info >> 8]["name"] == "cleanup_module"
    print("  OK  .gnu.linkonce.this_module (0x12c bytes, init @ +0xbc, exit @ +0x124)")

    # Check __param entries (10 x 16 bytes)
    pr = ko["sections"]["__param"]
    assert pr["size"] == 10 * 16, f"Expected 10 params (160B), got {pr['size']}B"
    expected_params = [
        ("mode", "param_ops_int", 0x01B6, 0x00),
        ("ev_shift", "param_ops_int", 0x01B6, 0x04),
        ("fixed_tv", "param_ops_int", 0x01B6, 0x08),
        ("hits", "param_ops_uint", 0x0124, 0x0C),
        ("last_mode", "param_ops_int", 0x0124, 0x10),
        ("last_fl", "param_ops_uint", 0x0124, 0x14),
        ("last_tv", "param_ops_uint", 0x0124, 0x18),
        ("eligible", "param_ops_int", 0x0124, 0x20),
        ("saved_mode", "param_ops_int", 0x01B6, 0x24),
        ("ui", "param_ops_ui", 0x01B6, 0x00),
    ]
    rodata = ko["sections"][".rodata"]["data"]
    pr_rels = {}
    pr_rel_data = ko["sections"][".rel__param"]["data"]
    for i in range(0, len(pr_rel_data), 8):
        off, info = struct.unpack_from("<II", pr_rel_data, i)
        assert (info & 0xFF) == 2
        pr_rels[off] = ko["syms"][info >> 8]["name"]
    for idx, (ename, eops, eperm, eoff) in enumerate(expected_params):
        base = idx * 16
        name_off, ops_add, perm, lvl, flg, var_off = struct.unpack_from("<IIHBB I", pr["data"], base)
        end = rodata.index(b"\x00", name_off)
        got_name = rodata[name_off:end].decode()
        assert got_name == ename, f"param {idx}: name {got_name} != {ename}"
        assert pr_rels[base + 4] == eops, f"param {idx}: ops {pr_rels[base+4]} != {eops}"
        assert perm == eperm and lvl == 0 and flg == 0, f"param {idx}: perm {perm:#x} != {eperm:#x}"
        assert var_off == eoff, f"param {idx}: var_off {var_off:#x} != {eoff:#x}"

    # Verify custom param_ops_ui struct relocations in .rel.rodata
    ops_off = ko["sym_by_name"]["param_ops_ui"]["value"]
    ro_rels = {}
    ro_rel_data = ko["sections"][".rel.rodata"]["data"]
    for i in range(0, len(ro_rel_data), 8):
        off, info = struct.unpack_from("<II", ro_rel_data, i)
        assert (info & 0xFF) == 2
        ro_rels[off] = ko["syms"][info >> 8]["name"]
    assert ro_rels[ops_off] == "ui_set" and ro_rels[ops_off + 4] == "ui_get"
    assert struct.unpack_from("<I", rodata, ops_off + 8)[0] == 0
    print("  OK  __param (10 x 16-byte Linux 3.0.27 entries + custom param_ops_ui verified)")

    # Verify minss_table exact size (57 x 24 = 1368B), monotonic (num/den), and "Min.SS ..." labels
    tbl_off = ko["sym_by_name"]["minss_table"]["value"]
    dial_stops = 0
    prev_sec = None
    for i in range(57):
        val, emode, dial, num, den = struct.unpack_from("<hBBHH", rodata, tbl_off + i * 24)
        lbl_raw = rodata[tbl_off + i * 24 + 8 : tbl_off + i * 24 + 24]
        assert b"\x00" in lbl_raw, f"table[{i}] label not NUL-terminated: {lbl_raw!r}"
        lbl = lbl_raw.split(b"\x00", 1)[0].decode("ascii")
        assert lbl.startswith("Min.SS ") and len(lbl) <= 15, f"table[{i}] bad label {lbl!r}"
        assert emode in (1, 2) and dial in (0, 1)
        if emode == 1:
            assert num == 0 and den == 0
        else:
            assert num > 0 and den > 0
            sec = num / den
            if prev_sec is not None:
                assert sec < prev_sec, f"table[{i}] non-monotonic shutter speed {num}/{den} vs prev {prev_sec}"
            prev_sec = sec
        dial_stops += dial
    assert dial_stops == 39, f"Expected 39 dial stops, got {dial_stops}"
    print(f"  OK  minss_table (57 x 24B entries, {dial_stops} dial stops, monotonic fractions, 'Min.SS ...' labels)")

    # Check ALL relocation types across all .rel.* sections
    rel_count = 0
    for s in ko["shdrs"]:
        if s["type"] == 9:
            for i in range(0, s["size"], 8):
                off, info = struct.unpack_from("<II", s["data"], i)
                rtype = info & 0xFF
                assert rtype in (2, 28), f"Unsupported reloc type {rtype} in {s['name']}"
                rel_count += 1
    print(f"  OK  All {rel_count} relocations strictly R_ARM_ABS32 / R_ARM_CALL")

    # Check ALL undefined symbols exist in vmlinux.bin __ksymtab
    und = [s["name"] for s in ko["syms"] if s["shndx"] == 0 and s["name"]]
    for name in und:
        needle = b"\x00" + name.encode() + b"\x00"
        found = False
        idx = 0
        while True:
            pos = vm.find(needle, idx)
            if pos < 0:
                break
            str_va = VMLINUX_BASE + pos + 1
            kpos = vm.find(struct.pack("<I", str_va))
            if kpos >= 4 and (kpos % 4) == 0:
                val, = struct.unpack_from("<I", vm, kpos - 4)
                if 0x40038000 <= val <= 0x40800000:
                    found = True
                    break
            idx = pos + 1
        assert found, f"UND symbol {name} not exported in vmlinux.bin"
    print(f"  OK  All {len(und)} external kernel symbols verified in vmlinux.bin: {', '.join(und)}")
    return ko


def check_avcam_target(ko):
    print("\n[2/4] Verifying av-cam.bin v3.21 target signatures & Thumb-2 veneer...")
    with open(AVCAM_PATH, "rb") as f:
        av = f.read()

    magic, = struct.unpack_from("<I", av, 4)
    assert magic == 0x4C49524F, f"Bad ORIL magic: {magic:#x}"
    w0, w1 = struct.unpack_from("<II", av, HOOK_VA - AVCAM_BASE)
    assert (w0, w1) == (0x4606B5F7, 0xFBF3F242), f"Hook signature mismatch: {w0:#x} {w1:#x}"

    data = ko["sections"][".data"]["data"]
    pw_off = ko["sym_by_name"]["patch_words"]["value"]
    ow_off = ko["sym_by_name"]["orig_words"]["value"]
    pw0, pw1 = struct.unpack_from("<II", data, pw_off)
    ow0, ow1 = struct.unpack_from("<II", data, ow_off)
    assert pw0 == 0xF000F8DF
    assert (ow0, ow1) == (w0, w1)

    with tempfile.NamedTemporaryFile(delete=False) as tf:
        tf.write(struct.pack("<II", pw0, 0x3F001000))
        tpath = tf.name
    try:
        out = subprocess.check_output(
            [
                "arm-linux-gnu-objdump",
                "-D",
                "-b",
                "binary",
                "-m",
                "armv7",
                "-M",
                "force-thumb",
                "--adjust-vma=0x438df240",
                tpath,
            ]
        ).decode()
        assert "ldr.w\tpc, [pc]" in out and "0x438df244" in out, f"Bad veneer disasm:\n{out}"
    finally:
        os.unlink(tpath)
    print("  OK  ORIL magic (0x43541004) & stock bytes at 0x438df240 verified")
    print("  OK  Thumb-2 veneer decodes as: 438df240: ldr.w pc, [pc] @ 0x438df244")

    fl_table = []
    off = FL_TABLE_VA - AVCAM_BASE
    for i in range(27):
        fl_mm, tv = struct.unpack_from("<HH", av, off + i * 4)
        fl_table.append((fl_mm, tv))
    print(
        f"  OK  Loaded real Sony 27-entry FL->Tv table from 0x43bf4340 "
        f"({fl_table[0][0]}mm->{apex_to_str(fl_table[0][1])} .. "
        f"{fl_table[-1][0]}mm->{apex_to_str(fl_table[-1][1])})"
    )
    return fl_table


def sony_fl_to_tv(fl_table, fl_mm):
    if fl_mm <= fl_table[0][0]:
        return fl_table[0][1]
    for i in range(len(fl_table)):
        if fl_mm <= fl_table[i][0]:
            return fl_table[i][1]
    return fl_table[-1][1]


def stock_get_min_ss(fl_table, eff_mode, fl_mm):
    fl = max(fl_mm, 30)
    tv = sony_fl_to_tv(fl_table, fl)
    return max(0x1600, min(0x1900, tv))


class Arm32ModuleSim:
    """
    Instruction-accurate ARMv7-A simulator executing ACTUAL assembled machine code
    from patch/iso_min_ss.ko: hook_get_min_ss, ui_get, and ui_set.
    """

    TEXT_BASE = 0x3F000000
    DATA_BASE = 0x3F002000
    RODATA_BASE = 0x3F004000
    CTX_BASE = 0x44100000
    BUF_BASE = 0x44180000
    STACK_INIT = 0x44200000
    RETURN_LR = 0x438DFA0F

    def __init__(self, ko, fl_table):
        self.ko = ko
        self.fl_table = fl_table
        self.text = bytearray(ko["sections"][".text"]["data"])
        self.data = bytearray(ko["sections"][".data"]["data"])
        self.rodata = bytearray(ko["sections"][".rodata"]["data"])

        sec_bases = {}
        for name, base in [(".text", self.TEXT_BASE), (".data", self.DATA_BASE), (".rodata", self.RODATA_BASE)]:
            sec_bases[ko["sections"][name]["idx"]] = base

        # Apply R_ARM_ABS32 relocations in .text for local section symbols
        rel_text = ko["sections"][".rel.text"]["data"]
        for i in range(0, len(rel_text), 8):
            off, info = struct.unpack_from("<II", rel_text, i)
            rtype = info & 0xFF
            sym = ko["syms"][info >> 8]
            if rtype == 2 and sym["shndx"] in sec_bases:
                addend, = struct.unpack_from("<I", self.text, off)
                val = (sec_bases[sym["shndx"]] + sym["value"] + addend) & 0xFFFFFFFF
                struct.pack_into("<I", self.text, off, val)

    def set_cfg(self, mode=None, ev_shift=None, fixed_tv=None, eligible=None, saved_mode=None):
        if mode is not None:
            struct.pack_into("<i", self.data, 0, mode)
        if ev_shift is not None:
            struct.pack_into("<i", self.data, 4, ev_shift)
        if fixed_tv is not None:
            struct.pack_into("<i", self.data, 8, fixed_tv)
        if eligible is not None:
            struct.pack_into("<i", self.data, 32, eligible)
        if saved_mode is not None:
            struct.pack_into("<i", self.data, 36, saved_mode)

    def get_cfg(self):
        return {
            "mode": struct.unpack_from("<i", self.data, 0)[0],
            "ev_shift": struct.unpack_from("<i", self.data, 4)[0],
            "fixed_tv": struct.unpack_from("<i", self.data, 8)[0],
            "hits": struct.unpack_from("<I", self.data, 12)[0],
            "last_mode": struct.unpack_from("<i", self.data, 16)[0],
            "last_fl": struct.unpack_from("<I", self.data, 20)[0],
            "last_tv": struct.unpack_from("<I", self.data, 24)[0],
            "eligible": struct.unpack_from("<i", self.data, 32)[0],
            "saved_mode": struct.unpack_from("<i", self.data, 36)[0],
            "base_tv": struct.unpack_from("<I", self.data, 40)[0],
        }

    def _cond(self, cond, N, Z, C, V):
        return {
            0x0: Z == 1,
            0x1: Z == 0,
            0x2: C == 1,
            0x3: C == 0,
            0x4: N == 1,
            0x5: N == 0,
            0x8: C == 1 and Z == 0,
            0x9: C == 0 or Z == 1,
            0xA: N == V,
            0xB: N != V,
            0xC: Z == 0 and N == V,
            0xD: Z == 1 or N != V,
            0xE: True,
        }[cond]

    def _exec(self, start_va, init_regs, mem_init=None, eff_mode=1, fl_35eq=52, expect_hook=False):
        mem = {}
        for i, b in enumerate(self.text):
            mem[self.TEXT_BASE + i] = b
        for i, b in enumerate(self.data):
            mem[self.DATA_BASE + i] = b
        for i, b in enumerate(self.rodata):
            mem[self.RODATA_BASE + i] = b
        if mem_init:
            mem.update(mem_init)

        def w32(addr, val):
            for k in range(4):
                mem[addr + k] = (val >> (8 * k)) & 0xFF

        def r32(addr):
            return sum(mem.get(addr + k, 0) << (8 * k) for k in range(4))

        def r16(addr):
            return mem.get(addr, 0) | (mem.get(addr + 1, 0) << 8)

        regs = [0] * 16
        for k, v in init_regs.items():
            regs[k] = v
        regs[13] = self.STACK_INIT
        regs[14] = self.RETURN_LR
        regs[15] = start_va
        N = Z = C = V = 0

        for _ in range(2000):
            pc = regs[15]
            if pc == self.RETURN_LR:
                for i in range(len(self.data)):
                    self.data[i] = mem[self.DATA_BASE + i]
                assert regs[13] == self.STACK_INIT, f"SP mismatch: {regs[13]:#x}"
                return ("RET", regs[0], mem)
            if expect_hook and pc == HOOK_CONT:
                for i in range(len(self.data)):
                    self.data[i] = mem[self.DATA_BASE + i]
                assert regs[0] == eff_mode
                assert regs[6] == self.CTX_BASE
                assert regs[13] == self.STACK_INIT - 32
                return ("STOCK", stock_get_min_ss(self.fl_table, eff_mode, fl_35eq), mem)

            insn = r32(pc)
            regs[15] = (pc + 4) & 0xFFFFFFFF
            cond = (insn >> 28) & 0xF
            if not self._cond(cond, N, Z, C, V):
                continue

            if (insn & 0x0FFF0000) == 0x092D0000:  # PUSH
                reglist = insn & 0xFFFF
                regs[13] -= 4 * bin(reglist).count("1")
                addr = regs[13]
                for r in range(16):
                    if reglist & (1 << r):
                        w32(addr, regs[r])
                        addr += 4
            elif (insn & 0x0FFF0000) == 0x08BD0000:  # POP
                reglist = insn & 0xFFFF
                addr = regs[13]
                for r in range(16):
                    if reglist & (1 << r):
                        regs[r] = r32(addr)
                        addr += 4
                regs[13] = addr
            elif (insn & 0x0FFFFFF0) == 0x012FFF30:  # BLX Rm
                target = regs[insn & 0xF]
                assert regs[13] % 8 == 0
                if target == GET_MODE:
                    regs[0] = eff_mode
                elif target == FL_TO_TV:
                    regs[0] = sony_fl_to_tv(self.fl_table, regs[0])
                else:
                    raise AssertionError(f"Unexpected BLX {target:#x}")
            elif (insn & 0x0FFFFFF0) == 0x012FFF10:  # BX Rm
                regs[15] = regs[insn & 0xF]
            elif (insn & 0x0E000000) == 0x0A000000:  # B / BL imm24
                if (insn >> 24) & 1:
                    regs[14] = (pc + 4) & 0xFFFFFFFF
                imm24 = insn & 0xFFFFFF
                if imm24 & 0x800000:
                    imm24 -= 0x1000000
                regs[15] = (pc + 8 + (imm24 << 2)) & 0xFFFFFFFF
            elif (insn & 0x0E100000) == 0x04100000:  # LDR / LDRB imm12
                rn = (insn >> 16) & 0xF
                rt = (insn >> 12) & 0xF
                u = (insn >> 23) & 1
                b = (insn >> 22) & 1
                imm12 = insn & 0xFFF
                base = (pc + 8) if rn == 15 else regs[rn]
                addr = base + imm12 if u else base - imm12
                regs[rt] = mem.get(addr, 0) if b else r32(addr)
            elif (insn & 0x0E100000) == 0x04000000:  # STR / STRB imm12
                rn = (insn >> 16) & 0xF
                rt = (insn >> 12) & 0xF
                u = (insn >> 23) & 1
                b = (insn >> 22) & 1
                imm12 = insn & 0xFFF
                addr = regs[rn] + imm12 if u else regs[rn] - imm12
                if b:
                    mem[addr] = regs[rt] & 0xFF
                else:
                    w32(addr, regs[rt])
            elif (insn & 0x0E100000) == 0x06100000:  # LDR / LDRB reg
                rn = (insn >> 16) & 0xF
                rt = (insn >> 12) & 0xF
                rm = insn & 0xF
                u = (insn >> 23) & 1
                b = (insn >> 22) & 1
                addr = regs[rn] + regs[rm] if u else regs[rn] - regs[rm]
                regs[rt] = mem.get(addr, 0) if b else r32(addr)
            elif (insn & 0x0E100000) == 0x06000000:  # STR / STRB reg
                rn = (insn >> 16) & 0xF
                rt = (insn >> 12) & 0xF
                rm = insn & 0xF
                u = (insn >> 23) & 1
                b = (insn >> 22) & 1
                addr = regs[rn] + regs[rm] if u else regs[rn] - regs[rm]
                if b:
                    mem[addr] = regs[rt] & 0xFF
                else:
                    w32(addr, regs[rt])
            elif (insn & 0x0E500090) == 0x00500090 and ((insn >> 22) & 1):  # LDRH / LDRSH imm8
                rn = (insn >> 16) & 0xF
                rt = (insn >> 12) & 0xF
                u = (insn >> 23) & 1
                sh = (insn >> 5) & 3
                imm8 = ((insn >> 4) & 0xF0) | (insn & 0xF)
                addr = regs[rn] + imm8 if u else regs[rn] - imm8
                val = r16(addr)
                if sh == 3 and (val & 0x8000):  # LDRSH
                    val |= 0xFFFF0000
                regs[rt] = val
            elif (insn & 0x0C000000) in (0x00000000, 0x02000000):  # Data processing
                I = (insn >> 25) & 1
                op = (insn >> 21) & 0xF
                S = (insn >> 20) & 1
                rn = (insn >> 16) & 0xF
                rd = (insn >> 12) & 0xF
                if I:
                    rot = ((insn >> 8) & 0xF) * 2
                    imm8 = insn & 0xFF
                    op2 = ((imm8 >> rot) | (imm8 << (32 - rot))) & 0xFFFFFFFF if rot else imm8
                else:
                    rm = insn & 0xF
                    sh_type = (insn >> 5) & 3
                    sh_amt = (insn >> 7) & 0x1F
                    val = regs[rm]
                    if sh_type == 0:
                        op2 = (val << sh_amt) & 0xFFFFFFFF
                    else:
                        raise NotImplementedError(f"Shift {sh_type} in {insn:#x}")
                a = regs[rn]
                if op == 0xD:  # MOV
                    res = op2
                    regs[rd] = res
                    if S:
                        N, Z = (res >> 31) & 1, int(res == 0)
                elif op == 0xF:  # MVN
                    res = (~op2) & 0xFFFFFFFF
                    regs[rd] = res
                    if S:
                        N, Z = (res >> 31) & 1, int(res == 0)
                elif op == 0x4:  # ADD
                    full = a + op2
                    res = full & 0xFFFFFFFF
                    regs[rd] = res
                    if S:
                        N, Z, C = (res >> 31) & 1, int(res == 0), int(full > 0xFFFFFFFF)
                        V = int((a >> 31) == (op2 >> 31) and (res >> 31) != (a >> 31))
                elif op == 0x2:  # SUB
                    res = (a - op2) & 0xFFFFFFFF
                    regs[rd] = res
                    if S:
                        N, Z, C = (res >> 31) & 1, int(res == 0), int(a >= op2)
                        V = int((a >> 31) != (op2 >> 31) and (res >> 31) != (a >> 31))
                elif op == 0x3:  # RSB (op2 - a)
                    res = (op2 - a) & 0xFFFFFFFF
                    regs[rd] = res
                    if S:
                        N, Z, C = (res >> 31) & 1, int(res == 0), int(op2 >= a)
                        V = int((op2 >> 31) != (a >> 31) and (res >> 31) != (op2 >> 31))
                elif op == 0xA:  # CMP (a - op2)
                    res = (a - op2) & 0xFFFFFFFF
                    N, Z, C = (res >> 31) & 1, int(res == 0), int(a >= op2)
                    V = int((a >> 31) != (op2 >> 31) and (res >> 31) != (a >> 31))
                elif op == 0xB:  # CMN (a + op2)
                    full = a + op2
                    res = full & 0xFFFFFFFF
                    N, Z, C = (res >> 31) & 1, int(res == 0), int(full > 0xFFFFFFFF)
                    V = int((a >> 31) == (op2 >> 31) and (res >> 31) != (a >> 31))
                else:
                    raise NotImplementedError(f"DP op={op:#x} insn={insn:#x}")
            else:
                raise NotImplementedError(f"Unhandled ARM insn {insn:#010x} at {pc:#x}")
        raise RuntimeError("Simulation did not terminate")

    def run_hook(self, eff_mode, fl_35eq, movie_val=0, iso_mode=0):
        mem_init = {}
        for off, val in [(0x2BC, movie_val), (0x328, iso_mode)]:
            for k in range(4):
                mem_init[self.CTX_BASE + off + k] = (val >> (8 * k)) & 0xFF
        mem_init[self.CTX_BASE + 0x51C] = fl_35eq & 0xFF
        mem_init[self.CTX_BASE + 0x51D] = (fl_35eq >> 8) & 0xFF
        kind, val, _ = self._exec(
            self.TEXT_BASE + self.ko["sym_by_name"]["hook_get_min_ss"]["value"],
            {0: self.CTX_BASE, 4: 0xDEADBEEF, 5: 0xCAFEBABE, 6: 0x12345678, 7: 0x87654321},
            mem_init=mem_init,
            eff_mode=eff_mode,
            fl_35eq=fl_35eq,
            expect_hook=True,
        )
        return ("OVERRIDE" if kind == "RET" else "STOCK", val)

    def run_ui_get(self):
        _, length, mem = self._exec(
            self.TEXT_BASE + self.ko["sym_by_name"]["ui_get"]["value"],
            {0: self.BUF_BASE, 1: 0},
        )
        raw = bytes(mem.get(self.BUF_BASE + i, 0) for i in range(length))
        assert mem.get(self.BUF_BASE + length, 0xFF) == 0, "ui_get output not NUL-terminated"
        return raw.decode("ascii")

    def run_ui_set(self, cmd_str):
        mem_init = {self.BUF_BASE + i: b for i, b in enumerate(cmd_str.encode("ascii") + b"\x00")}
        _, ret, _ = self._exec(
            self.TEXT_BASE + self.ko["sym_by_name"]["ui_set"]["value"],
            {0: self.BUF_BASE, 1: 0},
            mem_init=mem_init,
        )
        return ret - 0x100000000 if (ret & 0x80000000) else ret


def run_simulations(ko, fl_table):
    print("\n[3/4] Executing ACTUAL assembled ARMv7 machine code of hook_get_min_ss...")
    sim = Arm32ModuleSim(ko, fl_table)

    # Test 1: Mode 0 (OFF) in Still A + ISO AUTO -> stock pass-through, BUT eligible == 1!
    sim.set_cfg(mode=0)
    kind, tv = sim.run_hook(eff_mode=1, fl_35eq=52)
    assert kind == "STOCK" and tv == 0x1600
    assert sim.get_cfg()["last_tv"] == 0 and sim.get_cfg()["eligible"] == 1
    assert sim.run_ui_get() == "-\n"
    print("  OK  mode=0 (OFF) in Still A+ISO AUTO -> stock, eligible=1, ui='-'")

    # Test 2: Non-applicable modes -> stock pass-through AND eligible == 0, ui == '0'
    sim.set_cfg(mode=2, fixed_tv=0x1800)
    for label, em, mv, iso in [
        ("Program Auto (P)", 0, 0, 0),
        ("Shutter Priority (S)", 2, 0, 0),
        ("Manual (M)", 3, 0, 0),
        ("iAuto", 4, 0, 0),
        ("SCN (HHT)", 18, 0, 0),
        ("Movie (rec=1)", 1, 1, 0),
        ("Movie (rec=2)", 1, 2, 0),
        ("Movie (rec=3)", 1, 3, 0),
        ("Manual ISO (ISO 400)", 1, 0, 7),
        ("Multi-Frame NR", 1, 0, 45),
    ]:
        kind, _ = sim.run_hook(eff_mode=em, fl_35eq=52, movie_val=mv, iso_mode=iso)
        assert kind == "STOCK", f"{label} should fall back to stock!"
        assert sim.get_cfg()["last_tv"] == 0 and sim.get_cfg()["eligible"] == 0
        assert sim.run_ui_get() == "0\n"
    print("  OK  All 10 non-applicable modes (P/S/M/iAuto/SCN/Movie/Manual ISO) -> stock, eligible=0, ui='0'")

    # Test 3: Mode 1 (Relative presets) + manual lens sentinels (FL=0 & FL=0xFFFF) in Still A + ISO AUTO
    for shift, lbl in [
        (-2, "Min.SS SLW-\t1/15\n"),
        (-1, "Min.SS SLOW\t1/30\n"),
        (0, "Min.SS STD\t1/60\n"),
        (1, "Min.SS FAST\t1/125\n"),
        (2, "Min.SS FST+\t1/250\n"),
    ]:
        sim.set_cfg(mode=1, ev_shift=shift)
        kind, tv = sim.run_hook(eff_mode=1, fl_35eq=53)  # 35mm APS-C lens -> 53mm 35mm-eq
        expected = max(0x0B00, min(0x1C00, sony_fl_to_tv(fl_table, 53) + (shift << 8)))
        assert kind == "OVERRIDE" and tv == expected and sim.get_cfg()["eligible"] == 1
        assert sim.get_cfg()["base_tv"] == 0x1600
        assert sim.run_ui_get() == lbl, f"shift={shift}: got {sim.run_ui_get()!r} != {lbl!r}"
    for sentinel_fl in (0, 0xFFFF):
        sim.set_cfg(mode=1, ev_shift=0)
        kind, tv = sim.run_hook(eff_mode=1, fl_35eq=sentinel_fl)
        assert kind == "OVERRIDE" and tv == 0x1600 and sim.get_cfg()["base_tv"] == 0x1600
        assert sim.run_ui_get() == "Min.SS STD\t1/60\n"
    print("  OK  All 5 REL presets (53mm 35mm-eq) + manual lens sentinels (0 & 0xFFFF -> 1/60s) verified")

    for req, exp, elbl in [
        (0x0B00, 0x0B00, 'Min.SS 30"\t30/1\n'),
        (0x0E55, 0x0E55, 'Min.SS 3.2"\t32/10\n'),
        (0x0F00, 0x0F00, 'Min.SS 2"\t2/1\n'),
        (0x1155, 0x1155, 'Min.SS 0.4"\t4/10\n'),
        (0x1400, 0x1400, "Min.SS 1/15\t1/15\n"),
        (0x1600, 0x1600, "Min.SS 1/60\t1/60\n"),
        (0x1700, 0x1700, "Min.SS 1/125\t1/125\n"),
        (0x18AA, 0x18AA, "Min.SS 1/400\t1/400\n"),
        (0x1A00, 0x1A00, "Min.SS 1/1000\t1/1000\n"),
        (0x1C00, 0x1C00, "Min.SS 1/4000\t1/4000\n"),
        (-100, 0x0B00, 'Min.SS 30"\t30/1\n'),
        (0x9999, 0x1C00, "Min.SS 1/4000\t1/4000\n"),
    ]:
        sim.set_cfg(mode=2, fixed_tv=req)
        kind, tv = sim.run_hook(eff_mode=1, fl_35eq=0)
        assert kind == "OVERRIDE" and tv == exp
        assert sim.run_ui_get() == elbl, f"req={req:#x}: got {sim.run_ui_get()!r} != {elbl!r}"
    print("  OK  Fixed speeds (30\"..1/4000) + clamping + ui label + fraction verified")

    print("\n[4/4] Simulating ACTUAL ARMv7 ui_set('T'/'+'/'-') toggle & 39-stop dial walk...")
    # Ineligible rejection
    sim.set_cfg(mode=2, fixed_tv=0x1700, eligible=0)
    assert sim.run_ui_set("T") == -22
    assert sim.run_ui_set("+") == -22
    assert sim.run_ui_set("-") == -22
    assert sim.run_ui_get() == "0\n"

    # Toggle OFF -> ON remembers FIXED 1/125
    sim.set_cfg(mode=2, fixed_tv=0x1700, eligible=1, saved_mode=2)
    assert sim.run_ui_get() == "Min.SS 1/125\t1/125\n"
    assert sim.run_ui_set("T") == 0
    assert sim.get_cfg()["mode"] == 0 and sim.run_ui_get() == "-\n"
    assert sim.run_ui_set("+") == -22  # dial ignored when OFF
    assert sim.run_ui_set("T") == 0
    assert sim.get_cfg()["mode"] == 2 and sim.get_cfg()["fixed_tv"] == 0x1700
    assert sim.run_ui_get() == "Min.SS 1/125\t1/125\n"

    # Toggle OFF -> ON remembers REL FAST & resolves exact fraction IMMEDIATELY from cached base_tv!
    sim.set_cfg(mode=1, ev_shift=1, eligible=1, saved_mode=1)
    sim.run_hook(eff_mode=1, fl_35eq=53)  # populates base_tv = 0x1600, last_tv = 0x1700 (1/125)
    assert sim.run_ui_get() == "Min.SS FAST\t1/125\n"
    assert sim.run_ui_set("T") == 0 and sim.run_ui_get() == "-\n"
    assert sim.run_ui_set("T") == 0 and sim.get_cfg()["mode"] == 1
    assert sim.run_ui_get() == "Min.SS FAST\t1/125\n", f"Expected instant 1/125, got {sim.run_ui_get()!r}"

    # Dial stepping across SLW-..FST+ immediately updates resolved fraction (no AE tick needed!)
    # Test with 16mm APS-C lens (24mm 35mm-eq -> STD 1/25s) while initially OFF -> toggle ON -> step
    sim.set_cfg(mode=0, ev_shift=-2, saved_mode=1)
    sim.run_hook(eff_mode=1, fl_35eq=24)  # OFF still refreshes base_tv = 0x14aa (1/25s)!
    assert sim.get_cfg()["base_tv"] == 0x14AA
    assert sim.run_ui_set("T") == 0
    expected_24mm = [
        "Min.SS SLW-\t1/6\n",
        "Min.SS SLOW\t1/13\n",
        "Min.SS STD\t1/25\n",
        "Min.SS FAST\t1/50\n",
        "Min.SS FST+\t1/100\n",
    ]
    for idx_rel, exp_ui in enumerate(expected_24mm):
        got_ui = sim.run_ui_get()
        assert got_ui == exp_ui, f"24mm REL step {idx_rel}: got {got_ui!r} != {exp_ui!r}"
        if idx_rel < 4:
            assert sim.run_ui_set("+") == 0

    # Walk all 39 dial stops from Min.SS SLW- up to Min.SS 1/4000 and back down
    sim.set_cfg(mode=1, ev_shift=-2, eligible=1)
    up_labels = [sim.run_ui_get().split("\t", 1)[0]]
    for _ in range(45):
        assert sim.run_ui_set("+") == 0
        lbl = sim.run_ui_get().split("\t", 1)[0]
        if lbl != up_labels[-1]:
            up_labels.append(lbl)
    assert len(up_labels) == 39, f"Expected 39 up stops, got {len(up_labels)}: {up_labels}"
    assert up_labels[0] == "Min.SS SLW-" and up_labels[4] == "Min.SS FST+" and up_labels[5] == 'Min.SS 30"'
    assert up_labels[13] == "Min.SS 1/8" and up_labels[14] == "Min.SS 1/15" and up_labels[-1] == "Min.SS 1/4000"

    down_labels = [sim.run_ui_get().split("\t", 1)[0]]
    for _ in range(45):
        assert sim.run_ui_set("-") == 0
        lbl = sim.run_ui_get().split("\t", 1)[0]
        if lbl != down_labels[-1]:
            down_labels.append(lbl)
    assert down_labels == list(reversed(up_labels)), "Down walk did not reverse up walk identically!"
    print(f"  OK  Toggle memory (FIXED & REL), ineligibility guards, and 39-stop dial walk verified!")
    print(f"      Dial curve: {' -> '.join(up_labels[:6])} ... {' -> '.join(up_labels[20:24])} ... {up_labels[-1]}")


if __name__ == "__main__":
    ko = check_elf_and_abi()
    fl_table = check_avcam_target(ko)
    run_simulations(ko, fl_table)
    print("\nALL CHECKS & ARMv7 MACHINE-CODE SIMULATIONS PASSED 100%!")
