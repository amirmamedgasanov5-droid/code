package app.sakina.reader.transitions;

import android.view.View;

public class CubeInTransf extends ABaseTransf {
    @Override
    public boolean isPagingEnabled() {
        return true;
    }

    @Override
    protected void onTransform(View view, float f) {
        view.setPivotX(f <= 0.0f ? view.getWidth() : 0.0f);
        view.setPivotY(view.getHeight());
        view.setRotationY(f * (-90.0f));
    }
}
