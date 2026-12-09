package ing.galgaev.quran.animation;

import android.view.View;

/* loaded from: classes.dex */
public class CubeInTransf extends ABaseTransf {
    @Override // ing.galgaev.quran.animation.ABaseTransf
    public boolean isPagingEnabled() {
        return true;
    }

    @Override // ing.galgaev.quran.animation.ABaseTransf
    protected void onTransform(View view, float f) {
        view.setPivotX(f <= 0.0f ? view.getWidth() : 0.0f);
        view.setPivotY(view.getHeight());
        view.setRotationY(f * (-90.0f));
    }
}
