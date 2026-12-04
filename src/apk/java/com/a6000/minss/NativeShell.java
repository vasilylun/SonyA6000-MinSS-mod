package com.a6000.minss;

import android.content.Context;
import android.util.Log;

import java.io.File;

/**
 * JNI bridge to Sony A6000 bootin.elf UIPC shell service (queue 0x0094020a, cmd 0x00940005).
 * Runs commands asynchronously as native Linux root outside the Android chroot.
 *
 * IMPORTANT: Every command passed to exec() MUST be <= 255 bytes and end with "&"
 * so bootin.elf's single-threaded message loop never blocks.
 */
public final class NativeShell {
    private static final String TAG = "A6000MinSS";

    private static boolean sLoaded = false;
    private static String sLoadError = null;

    static {
        try {
            System.loadLibrary("minss_ipc");
            sLoaded = true;
        } catch (UnsatisfiedLinkError e) {
            sLoaded = false;
            sLoadError = e.getMessage();
            Log.e(TAG, "Failed to load libminss_ipc.so", e);
        } catch (Throwable t) {
            sLoaded = false;
            sLoadError = t.toString();
            Log.e(TAG, "Unexpected error loading libminss_ipc.so", t);
        }
    }

    private NativeShell() {}

    public static native int exec(String cmd);

    public static boolean isAvailable() {
        return sLoaded;
    }

    public static String getLoadError() {
        return sLoadError;
    }

    /**
     * Builds the native-Linux root command to invoke our extracted autorun.sh
     * inside /android<appFilesDir>/autorun.sh.
     */
    public static String buildAutorunCmd(Context ctx, String action) {
        File dir = ctx.getFilesDir();
        String path = (dir != null)
                ? dir.getAbsolutePath()
                : "/data/data/com.a6000.minss/files";
        return "/bin/sh /android" + path + "/autorun.sh " + action + " </dev/null >/dev/null 2>&1 &";
    }

    public static int execAutorun(Context ctx, String action) {
        return execSafe(buildAutorunCmd(ctx, action));
    }

    public static int execSafe(String cmd) {
        if (!sLoaded) {
            Log.e(TAG, "NativeShell unavailable: " + sLoadError);
            return -100;
        }
        if (cmd == null || cmd.length() == 0 || cmd.length() > 255) {
            Log.e(TAG, "Invalid command length");
            return -3;
        }
        try {
            int rc = exec(cmd);
            Log.i(TAG, "IPC exec rc=" + rc + " cmd=" + cmd);
            return rc;
        } catch (Throwable t) {
            Log.e(TAG, "IPC exec threw exception", t);
            return -101;
        }
    }
}
