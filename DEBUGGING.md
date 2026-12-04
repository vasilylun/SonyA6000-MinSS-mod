# DEBUGGING
The app already shows live status and logs on the bottom panel, but if that's not enough you can telnet to the camera to inspect app state or run the scripts manually.

## Inspecting installed app logs & saved state (via telnet)
```sh
# Boot / Apply / Remove log
cat /android/data/data/com.a6000.minss/files/boot.log

# Persisted Min.SS setting restored across battery pulls
cat /android/data/local/mods/min_ss.conf

# Live kernel module & HUD status
sh /android/data/data/com.a6000.minss/files/iso_min_ss.sh status
sh /android/data/data/com.a6000.minss/files/gui_min_ss.sh status
```

## Manual standalone testing (without the APK)
1. Copy the `patch/` binaries & scripts to the camera's `/data/local/tmp`:
    - `adb connect <IP_OF_A6000>:5555`
    - `adb push ./patch/iso_min_ss.* ./patch/gui_* /data/local/tmp/`
2. Connect via telnet to the camera to get a root shell:
    - `telnet <IP_OF_A6000>`
3. Load, inspect, and unload (always unload GUI **before** AE):
    ```sh
    # Load the Min.SS AE kernel module
    sh /android/data/local/tmp/iso_min_ss.sh load
    sh /android/data/local/tmp/iso_min_ss.sh status

    # Load the Min.SS GUI HUD + dial/ISO hook
    sh /android/data/local/tmp/gui_min_ss.sh load
    sh /android/data/local/tmp/gui_min_ss.sh status

    # Unload GUI first, then AE module, when finished testing
    sh /android/data/local/tmp/gui_min_ss.sh unload
    sh /android/data/local/tmp/iso_min_ss.sh unload
    ```
