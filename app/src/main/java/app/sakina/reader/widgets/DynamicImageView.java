package app.sakina.reader.widgets;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;

public class DynamicImageView extends ImageView {
    public DynamicImageView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override
    protected void onMeasure(int i, int i2) {
        if (getDrawable() != null) {
            int width = View.MeasureSpec.getSize(i);
            android.graphics.drawable.Drawable drawable = getDrawable();
            setMeasuredDimension(width, (int) Math.ceil((width * drawable.getIntrinsicHeight()) / (float) drawable.getIntrinsicWidth()));
        } else {
            super.onMeasure(i, i2);
        }
    }
}
