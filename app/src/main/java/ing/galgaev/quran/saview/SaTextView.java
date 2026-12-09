package ing.galgaev.quran.saview;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.TextView;

/* loaded from: classes.dex */
public class SaTextView extends TextView {
    public SaTextView(Context context) {
        super(context);
    }

    public SaTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public SaTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public SaTextView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
    }

    @Override // android.widget.TextView, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int measuredWidth = getMeasuredWidth();
        setMeasuredDimension(measuredWidth + ((int) (measuredWidth * 0.1f)), getMeasuredHeight());
    }
}
