package android.app;

import android.content.Context;
import android.content.res.AssetManager;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import java.io.File;

public class Activity extends Context {
    public Activity() {}
    protected void onCreate(Bundle savedInstanceState) {}
    protected void onResume() {}
    protected void onPause() {}
    public boolean onKeyDown(int keyCode, KeyEvent event) { return false; }
    public void finish() {}
    public void setContentView(View view) {}
    public AssetManager getAssets() { return null; }
    public File getFilesDir() { return null; }
}
