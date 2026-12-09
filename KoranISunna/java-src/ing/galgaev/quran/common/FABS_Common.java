package ing.galgaev.quran.common;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class FABS_Common implements View.OnClickListener {
    Activity act;
    View.OnClickListener click;
    Context ctx;
    private FloatingActionButton fab1;
    private FloatingActionButton fab2;
    private FloatingActionButton fab3;
    private FloatingActionButton fab_Main;
    Animation hide_fab_1;
    Animation hide_fab_2;
    Animation hide_fab_3;
    private boolean isMenusShowing = true;
    private boolean isShowFloatSubMenu;
    Animation show_fab_1;
    Animation show_fab_2;
    Animation show_fab_3;

    public FABS_Common(Context context) {
        this.ctx = context;
        this.act = (Activity) context;
        this.click = (View.OnClickListener) this.act;
        floatingActionButtons();
    }

    private void floatingActionButtons() {
        this.fab_Main = (FloatingActionButton) this.act.findViewById(R.id.fab);
        this.fab_Main.setOnClickListener(this);
        this.show_fab_1 = AnimationUtils.loadAnimation(this.act.getApplication(), R.anim.fab1_show);
        this.hide_fab_1 = AnimationUtils.loadAnimation(this.act.getApplication(), R.anim.fab1_hide);
        this.show_fab_2 = AnimationUtils.loadAnimation(this.act.getApplication(), R.anim.fab2_show);
        this.hide_fab_2 = AnimationUtils.loadAnimation(this.act.getApplication(), R.anim.fab2_hide);
        this.show_fab_3 = AnimationUtils.loadAnimation(this.act.getApplication(), R.anim.fab3_show);
        this.hide_fab_3 = AnimationUtils.loadAnimation(this.act.getApplication(), R.anim.fab3_hide);
        this.fab1 = (FloatingActionButton) this.act.findViewById(R.id.fab_1);
        this.fab2 = (FloatingActionButton) this.act.findViewById(R.id.fab_2);
        this.fab3 = (FloatingActionButton) this.act.findViewById(R.id.fab_3);
        this.fab1.setOnClickListener(this);
        this.fab2.setOnClickListener(this);
        this.fab3.setOnClickListener(this);
    }

    private void floatingSubMenuMoving() {
        boolean z = this.isShowFloatSubMenu;
        Float valueOf = Float.valueOf(1.5f);
        Float valueOf2 = Float.valueOf(0.25f);
        Float valueOf3 = Float.valueOf(1.7f);
        if (z) {
            this.isShowFloatSubMenu = false;
            hideSubMenu(this.fab1, this.hide_fab_1, valueOf3, valueOf2);
            hideSubMenu(this.fab2, this.hide_fab_2, valueOf, valueOf);
            hideSubMenu(this.fab3, this.hide_fab_3, valueOf2, valueOf3);
            return;
        }
        this.isShowFloatSubMenu = true;
        showSubMenu(this.fab1, this.show_fab_1, valueOf3, valueOf2);
        showSubMenu(this.fab2, this.show_fab_2, valueOf, valueOf);
        showSubMenu(this.fab3, this.show_fab_3, valueOf2, valueOf3);
    }

    void showSubMenu(FloatingActionButton floatingActionButton, Animation animation, Float f, Float f2) {
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) floatingActionButton.getLayoutParams();
        layoutParams.rightMargin += (int) (floatingActionButton.getWidth() * f.floatValue());
        layoutParams.bottomMargin += (int) (floatingActionButton.getHeight() * f2.floatValue());
        floatingActionButton.setLayoutParams(layoutParams);
        floatingActionButton.startAnimation(animation);
        floatingActionButton.setClickable(true);
    }

    void hideSubMenu(FloatingActionButton floatingActionButton, Animation animation, Float f, Float f2) {
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) floatingActionButton.getLayoutParams();
        layoutParams.rightMargin -= (int) (floatingActionButton.getWidth() * f.floatValue());
        layoutParams.bottomMargin -= (int) (floatingActionButton.getHeight() * f2.floatValue());
        floatingActionButton.setLayoutParams(layoutParams);
        floatingActionButton.startAnimation(animation);
        floatingActionButton.setClickable(false);
    }

    public void showMain() {
        this.fab_Main.show();
        animateUp(this.fab1);
        animateUp(this.fab2);
        animateUp(this.fab3);
    }

    public void hideMain() {
        if (this.isShowFloatSubMenu) {
            floatingSubMenuMoving();
        }
        this.fab_Main.hide();
        animateFall(this.fab1);
        animateFall(this.fab2);
        animateFall(this.fab3);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        floatingSubMenuMoving();
        this.click.onClick(view);
    }

    public void scrollClose() {
        if (this.isMenusShowing) {
            if (this.isShowFloatSubMenu) {
                floatingSubMenuMoving();
            }
            animateFall(this.fab_Main);
            animateFall(this.fab1);
            animateFall(this.fab2);
            animateFall(this.fab3);
            this.isMenusShowing = false;
        }
    }

    public void scrollShow() {
        if (this.isMenusShowing) {
            return;
        }
        animateUp(this.fab_Main);
        animateUp(this.fab1);
        animateUp(this.fab2);
        animateUp(this.fab3);
        this.isMenusShowing = true;
    }

    private void animateFall(View view) {
        view.animate().translationY(view.getBottom()).setInterpolator(new AccelerateInterpolator()).start();
    }

    private void animateUp(View view) {
        view.animate().translationY(0.0f).setInterpolator(new DecelerateInterpolator()).start();
    }
}
