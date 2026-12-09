package ing.galgaev.quran.saview;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.VideoView;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class SaVideoView extends VideoView {
    private int mVideoHeight;
    private int mVideoWidth;

    public SaVideoView(Context context) {
        super(context);
    }

    public SaVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public SaVideoView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public SaVideoView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
    }

    public void setClipResolution(int[] iArr) {
        this.mVideoWidth = iArr[0];
        this.mVideoHeight = iArr[1];
        Log.d(Log.MY_LOGS, "Ширина → " + this.mVideoWidth + "  : Высота ↨ " + this.mVideoHeight);
    }

    @Override // android.widget.VideoView, android.view.SurfaceView, android.view.View
    protected void onMeasure(int i, int i2) {
        int i3;
        super.onMeasure(i, i2);
        int defaultSize = getDefaultSize(this.mVideoWidth, i);
        int defaultSize2 = getDefaultSize(this.mVideoHeight, i2);
        int i4 = this.mVideoWidth;
        if (i4 > 0 && (i3 = this.mVideoHeight) > 0) {
            defaultSize2 = (i3 * defaultSize) / i4;
        }
        Log.d(Log.MY_LOGS, " Установить Ширина → " + defaultSize + "  : Установить Высота ↨ " + defaultSize2);
        setMeasuredDimension(defaultSize, defaultSize2);
    }
}
