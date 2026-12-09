package ing.galgaev.quran.saview;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.os.Build;
import android.os.PowerManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.widget.TextSwitcher;
import ing.galgaev.quran.Widget;
import ing.galgaev.quran.adapters.WordsGridAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.database.DB_Local_Papper;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.util.Random;

/* loaded from: classes.dex */
public class SAnimator {
    AnimatorSet animatorSet;
    public String[] caligAr = {"!", "%", "&", "+", ",", "-", ".", PNG_Paper_Service.IN_DIR, PNG_Paper_Service.D0, Widget.WG_QURAN, Widget.WG_ULYAMA, Widget.WG_AZKAR_STAR, Widget.WG_NAMES, Widget.WG_HIJRA, "7", "8", "9", ":", "<", "=", ">", "?", "{", "}", "A", "E", "U", "Y", "B", "C", "F", "G", "H", "J", "K", "L", "M", "N", "P", "Q", "R", "S", "T", "V", "W", "X", "Y", "Z", "a", "e", "i", "o", "b", "c", "d", "g", "h", "j", "k", "m", "n", "p", "q", "r", WordsGridAdapter.RES_WORDS, "t", "w", DB_Local_Papper.COLUMN_X, "z"};
    String[] caligArAll = {"!", "\"", "#", "$", "%", "&", "'", "(", ")", "*", "+", ",", "-", ".", PNG_Paper_Service.IN_DIR, PNG_Paper_Service.D0, Widget.WG_QURAN, Widget.WG_QURAN_STARS, Widget.WG_ULYAMA, Widget.WG_AZKAR_STAR, Widget.WG_NAMES, Widget.WG_HIJRA, "7", "8", "9", ":", ";", "<", "=", ">", "?", "@", "{", "}", "A", "E", "I", "O", "U", "Y", "B", "C", "D", "F", "G", "H", "J", "K", "L", "M", "N", "P", "Q", "R", "S", "T", "V", "W", "X", "Y", "Z", "a", "e", "i", "o", "u", DB_Local_Papper.COLUMN_Y, "b", "c", "d", "f", "g", "h", "j", "k", "l", "m", "n", "p", "q", "r", WordsGridAdapter.RES_WORDS, "t", "v", "w", DB_Local_Papper.COLUMN_X, DB_Local_Papper.COLUMN_Y, "z"};
    Context ctx;
    boolean isPowerSaveMode;
    TextSwitcher mTextSwitch;
    Animation shakeanimation;
    ObjectAnimator vErh;
    ObjectAnimator vLevo;
    ObjectAnimator vNiz;
    ObjectAnimator vPravo;
    ObjectAnimator vStart;

    public SAnimator(Context context, TextSwitcher textSwitcher) {
        this.ctx = context;
        this.mTextSwitch = textSwitcher;
        PowerManager powerManager = (PowerManager) context.getSystemService("power");
        if (Build.VERSION.SDK_INT < 21 || !powerManager.isPowerSaveMode()) {
            return;
        }
        this.isPowerSaveMode = true;
    }

    public void removeAnimListeners() {
        if (this.isPowerSaveMode) {
            return;
        }
        this.vStart.removeAllListeners();
        this.vPravo.removeAllListeners();
        this.vLevo.removeAllListeners();
        this.vErh.removeAllListeners();
        this.vNiz.removeAllListeners();
        this.vStart.end();
        this.vPravo.end();
        this.vLevo.end();
        this.vErh.end();
        this.vNiz.end();
        this.vStart.cancel();
        this.vPravo.cancel();
        this.vLevo.cancel();
        this.vErh.cancel();
        this.vNiz.cancel();
        ObjectAnimator.ofFloat(this.mTextSwitch, "rotationY", 0.0f).start();
        ObjectAnimator.ofFloat(this.mTextSwitch, "rotationX", 0.0f).start();
    }

    public void stopSuraAnimation() {
        if (this.isPowerSaveMode) {
            return;
        }
        AccelerateInterpolator accelerateInterpolator = new AccelerateInterpolator();
        DecelerateInterpolator decelerateInterpolator = new DecelerateInterpolator();
        this.vStart = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationY", 0.0f, -20.0f);
        this.vStart.setDuration(5000L);
        this.vStart.setInterpolator(decelerateInterpolator);
        this.vStart.start();
        this.vStart.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vPravo.start();
            }
        });
        this.vPravo = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationY", -20.0f, 15.0f);
        this.vPravo.setDuration(10000L);
        this.vPravo.setInterpolator(accelerateInterpolator);
        this.vLevo = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationY", 15.0f, -20.0f);
        this.vLevo.setDuration(9000L);
        this.vLevo.setInterpolator(decelerateInterpolator);
        this.vPravo.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vLevo.start();
            }
        });
        this.vLevo.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.3
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vPravo.start();
            }
        });
        this.vErh = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationX", -5.0f, 20.0f);
        this.vErh.setDuration(26000L);
        this.vErh.setInterpolator(accelerateInterpolator);
        this.vErh.start();
        this.vNiz = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationX", 20.0f, -5.0f);
        this.vNiz.setDuration(23000L);
        this.vNiz.setInterpolator(accelerateInterpolator);
        this.vErh.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.4
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vNiz.start();
            }
        });
        this.vNiz.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.5
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vErh.start();
            }
        });
    }

    public void caligraphyDemo() {
        if (this.isPowerSaveMode) {
            return;
        }
        AccelerateInterpolator accelerateInterpolator = new AccelerateInterpolator();
        DecelerateInterpolator decelerateInterpolator = new DecelerateInterpolator();
        this.vStart = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationY", 0.0f, -25.0f);
        this.vStart.setDuration(5000L);
        this.vStart.setInterpolator(decelerateInterpolator);
        this.vStart.start();
        this.vPravo = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationY", -25.0f, 25.0f);
        this.vPravo.setDuration(5000L);
        this.vLevo = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationY", 25.0f, 0.0f);
        this.vLevo.setDuration(4000L);
        this.vLevo.setInterpolator(accelerateInterpolator);
        this.vStart.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.6
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vPravo.start();
            }
        });
        this.vPravo.removeAllListeners();
        this.vPravo.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.7
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vLevo.start();
            }
        });
        this.vLevo.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.8
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                int nextInt = new Random().nextInt(69);
                Log.d(DB_GBookmarks.LOG_TAG, "Anamtion - " + SAnimator.this.caligAr[nextInt]);
                SAnimator.this.mTextSwitch.setText(SAnimator.this.caligAr[nextInt]);
                SAnimator.this.vStart.start();
            }
        });
        this.vErh = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationX", -5.0f, 20.0f);
        this.vErh.setDuration(26000L);
        this.vErh.setInterpolator(accelerateInterpolator);
        this.vErh.start();
        this.vNiz = ObjectAnimator.ofFloat(this.mTextSwitch, "rotationX", 20.0f, -5.0f);
        this.vNiz.setDuration(23000L);
        this.vNiz.setInterpolator(decelerateInterpolator);
        this.vErh.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.9
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vNiz.start();
            }
        });
        this.vNiz.addListener(new AnimatorListenerAdapter() { // from class: ing.galgaev.quran.saview.SAnimator.10
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                SAnimator.this.vErh.start();
            }
        });
    }
}
