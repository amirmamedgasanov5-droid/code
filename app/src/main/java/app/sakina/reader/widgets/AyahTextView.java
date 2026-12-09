package app.sakina.reader.widgets;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.TextView;

public class AyahTextView extends TextView {
    public AyahTextView(Context context) {
        super(context);
    }

    public AyahTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public AyahTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public AyahTextView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
    }

    @Override
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int measuredWidth = getMeasuredWidth();
        setMeasuredDimension(measuredWidth + ((int) (measuredWidth * 0.1f)), getMeasuredHeight());
    }
}
