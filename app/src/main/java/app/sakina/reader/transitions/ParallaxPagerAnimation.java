package app.sakina.reader.transitions;

import android.view.View;
import androidx.viewpager.widget.ViewPager;

public class ParallaxPagerAnimation implements ViewPager.PageTransformer {
    private int id;
    private int border = 0;
    private float speed = 0.2f;

    public ParallaxPagerAnimation(int i) {
        this.id = i;
    }

    @Override
    public void transformPage(View view, float f) {
        View findViewById = view.findViewById(this.id);
        if (findViewById == null || f <= -1.0f || f >= 1.0f) {
            return;
        }
        findViewById.setTranslationX(-(findViewById.getWidth() * f * this.speed));
        float width = (view.getWidth() - this.border) / view.getWidth();
        if (f == 0.0f) {
            view.setScaleX(1.0f);
            view.setScaleY(1.0f);
        } else {
            view.setScaleX(width);
            view.setScaleY(width);
        }
    }

    public void setBorder(int i) {
        this.border = i;
    }

    public void setSpeed(float f) {
        this.speed = f;
    }
}
