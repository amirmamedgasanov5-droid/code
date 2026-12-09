package app.sakina.reader.widgets;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.VideoView;
import app.sakina.reader.core.AppLog;

public class BackdropVideoView extends VideoView {
    private int mVideoHeight;
    private int mVideoWidth;

    public BackdropVideoView(Context context) {
        super(context);
    }

    public BackdropVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public BackdropVideoView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public BackdropVideoView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
    }

    public void setClipResolution(int[] iArr) {
        this.mVideoWidth = iArr[0];
        this.mVideoHeight = iArr[1];
        AppLog.d(AppLog.MY_LOGS, "Ширина → " + this.mVideoWidth + "  : Высота ↨ " + this.mVideoHeight);
    }

    @Override
    protected void onMeasure(int i, int i2) {
        int i3;
        super.onMeasure(i, i2);
        int defaultSize = getDefaultSize(this.mVideoWidth, i);
        int defaultSize2 = getDefaultSize(this.mVideoHeight, i2);
        int i4 = this.mVideoWidth;
        if (i4 > 0 && (i3 = this.mVideoHeight) > 0) {
            defaultSize2 = (i3 * defaultSize) / i4;
        }
        AppLog.d(AppLog.MY_LOGS, " Установить Ширина → " + defaultSize + "  : Установить Высота ↨ " + defaultSize2);
        setMeasuredDimension(defaultSize, defaultSize2);
    }
}
