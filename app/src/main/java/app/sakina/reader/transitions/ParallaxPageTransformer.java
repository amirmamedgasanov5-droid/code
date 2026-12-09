package app.sakina.reader.transitions;

import android.view.View;
import androidx.viewpager.widget.ViewPager;

public class ParallaxPageTransformer implements ViewPager.PageTransformer {
    int id;

    public ParallaxPageTransformer(int i) {
        this.id = i;
    }

    @Override
    public void transformPage(View view, float f) {
        int width = view.getWidth();
        View findViewById = view.findViewById(this.id);
        if (f < -1.0f) {
            view.setAlpha(1.0f);
        } else if (f <= 1.0f) {
            findViewById.setTranslationX((-f) * (width / 2));
        } else {
            view.setAlpha(1.0f);
        }
    }
}
