package ing.galgaev.quran.common;

/* loaded from: classes.dex */
public enum FingerDirection {
    UP,
    DOWN,
    LEFT,
    RIGHT;

    private static boolean inRange(double d, float f, float f2) {
        return d >= ((double) f) && d < ((double) f2);
    }

    private static FingerDirection getDirection(double d) {
        if (inRange(d, 45.0f, 135.0f)) {
            return UP;
        }
        if (inRange(d, 0.0f, 45.0f) || inRange(d, 315.0f, 360.0f)) {
            return RIGHT;
        }
        if (inRange(d, 225.0f, 315.0f)) {
            return DOWN;
        }
        return LEFT;
    }

    public static FingerDirection get(float f, float f2, float f3, float f4) {
        return getDirection(getAngle(f, f2, f3, f4));
    }

    public static float getAngle(float f, float f2, float f3, float f4) {
        float degrees = (float) Math.toDegrees(Math.atan2(f - f2, f3 - f4));
        return degrees < 0.0f ? degrees + 360.0f : degrees;
    }
}
