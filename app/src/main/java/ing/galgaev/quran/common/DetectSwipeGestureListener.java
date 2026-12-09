package ing.galgaev.quran.common;

import android.view.GestureDetector;
import android.view.MotionEvent;
import ing.galgaev.quran.intrface.DetectSwipeDirectionActivity;

/* loaded from: classes.dex */
public class DetectSwipeGestureListener extends GestureDetector.SimpleOnGestureListener {
    private static int MAX_SWIPE_DISTANCE_X = 1000;
    private static int MAX_SWIPE_DISTANCE_Y = 1000;
    private static int MIN_SWIPE_DISTANCE_X = 100;
    private static int MIN_SWIPE_DISTANCE_Y = 100;
    private DetectSwipeDirectionActivity activity = null;

    public DetectSwipeDirectionActivity getActivity() {
        return this.activity;
    }

    public void setActivity(DetectSwipeDirectionActivity detectSwipeDirectionActivity) {
        this.activity = detectSwipeDirectionActivity;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
        float x = motionEvent.getX() - motionEvent2.getX();
        float y = motionEvent.getY() - motionEvent2.getY();
        float abs = Math.abs(x);
        float abs2 = Math.abs(y);
        if (abs >= MIN_SWIPE_DISTANCE_X && abs <= MAX_SWIPE_DISTANCE_X) {
            if (x > 0.0f) {
                this.activity.swipe();
            } else {
                this.activity.swipe();
            }
        }
        if (abs2 < MIN_SWIPE_DISTANCE_Y || abs2 > MAX_SWIPE_DISTANCE_Y) {
            return true;
        }
        if (y > 0.0f) {
            this.activity.swipe();
            return true;
        }
        this.activity.swipe();
        return true;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
        this.activity.singleTap();
        return true;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public boolean onDoubleTap(MotionEvent motionEvent) {
        this.activity.doubleTap();
        return true;
    }
}
