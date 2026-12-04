package com.a6000.minss;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

/**
 * Automatically restores the RAM-only Min.SS kernel module and GUI hook after:
 *   - Battery pull / deep power-off (WBI hibernation resume -> ACTION_PACKAGE_LIST_ADDED)
 *   - Full cold boot (BOOT_COMPLETED)
 *
 * Normal power switch OFF/ON uses Suspend-to-RAM (im_type=4), where RAM patches
 * survive natively without needing any re-load.
 */
public class BootReceiver extends BroadcastReceiver {
    private static final String TAG = "A6000MinSS";
    private static final String ACTION_PKG_LIST_ADDED =
            "PackageManagerService.intent.action.ACTION_PACKAGE_LIST_ADDED";
    private static final String ACTION_BOOT_COMPLETED =
            "android.intent.action.BOOT_COMPLETED";

    public void onReceive(Context context, Intent intent) {
        String action = (intent != null) ? intent.getAction() : null;
        Log.i(TAG, "BootReceiver.onReceive action=" + action);

        if (!ACTION_PKG_LIST_ADDED.equals(action) && !ACTION_BOOT_COMPLETED.equals(action)) {
            return;
        }

        // Fast opt-out checks before touching IPC
        if (ModDeployer.isAutoStartDisabled(context)) {
            Log.i(TAG, "Auto-start disabled by user; skipping.");
            return;
        }
        if (!ModDeployer.isExpectedKernel()) {
            Log.e(TAG, "Unsupported kernel: " + ModDeployer.getKernelRelease());
            return;
        }

        String deployErr = ModDeployer.ensureDeployed(context, false);
        if (deployErr != null) {
            Log.e(TAG, "Deploy failed: " + deployErr);
            return;
        }

        int rc = NativeShell.execAutorun(context, "boot");
        Log.i(TAG, "Triggered autorun.sh boot via UIPC, rc=" + rc);
    }
}
