package android.view;

import android.content.Context;

public class View {
    public static final int VISIBLE = 0;
    public static final int GONE = 8;

    public interface OnClickListener {
        void onClick(View v);
    }
    public interface OnFocusChangeListener {
        void onFocusChange(View v, boolean hasFocus);
    }
    public View(Context context) {}
    public void setOnClickListener(OnClickListener l) {}
    public void setOnFocusChangeListener(OnFocusChangeListener l) {}
    public void setFocusable(boolean focusable) {}
    public void setFocusableInTouchMode(boolean focusableInTouchMode) {}
    public final boolean requestFocus() { return false; }
    public void setPadding(int left, int top, int right, int bottom) {}
    public void setBackgroundColor(int color) {}
    public void setLayoutParams(ViewGroup.LayoutParams params) {}
    public void setVisibility(int visibility) {}
}
