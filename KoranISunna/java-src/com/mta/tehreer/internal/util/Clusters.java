package com.mta.tehreer.internal.util;

import com.mta.tehreer.collections.IntList;

/* loaded from: classes.dex */
public final class Clusters {
    public static void loadGlyphRange(int[] iArr, int i, int i2, boolean z, int i3, int[] iArr2) {
        if (!z) {
            iArr2[0] = iArr[i];
            iArr2[1] = forwardGlyphIndex(iArr, i2 - 1, i3) + 1;
        } else {
            iArr2[0] = iArr[i2 - 1];
            iArr2[1] = backwardGlyphIndex(iArr, i, i3) + 1;
        }
    }

    public static int leadingGlyphIndex(IntList intList, int i, boolean z, int i2) {
        if (!z) {
            return intList.get(i);
        }
        return backwardGlyphIndex(intList, i, i2);
    }

    public static int trailingGlyphIndex(IntList intList, int i, boolean z, int i2) {
        if (!z) {
            return forwardGlyphIndex(intList, i, i2);
        }
        return intList.get(i);
    }

    private static int forwardGlyphIndex(int[] iArr, int i, int i2) {
        int i3;
        int i4 = iArr[i];
        int length = iArr.length;
        do {
            i++;
            if (i >= length) {
                return i2 - 1;
            }
            i3 = iArr[i];
        } while (i3 == i4);
        return i3 - 1;
    }

    private static int forwardGlyphIndex(IntList intList, int i, int i2) {
        int i3;
        int i4 = intList.get(i);
        int size = intList.size();
        do {
            i++;
            if (i >= size) {
                return i2 - 1;
            }
            i3 = intList.get(i);
        } while (i3 == i4);
        return i3 - 1;
    }

    private static int backwardGlyphIndex(int[] iArr, int i, int i2) {
        int i3 = iArr[i];
        for (int i4 = i - 1; i4 >= 0; i4--) {
            int i5 = iArr[i4];
            if (i5 != i3) {
                return i5 - 1;
            }
        }
        return i2 - 1;
    }

    private static int backwardGlyphIndex(IntList intList, int i, int i2) {
        int i3 = intList.get(i);
        for (int i4 = i - 1; i4 >= 0; i4--) {
            int i5 = intList.get(i4);
            if (i5 != i3) {
                return i5 - 1;
            }
        }
        return i2 - 1;
    }

    public static int actualClusterStart(int[] iArr, int i) {
        int i2 = iArr[i];
        for (int i3 = i - 1; i3 >= 0; i3--) {
            if (iArr[i3] != i2) {
                return i3 + 1;
            }
        }
        return 0;
    }

    public static int actualClusterStart(IntList intList, int i) {
        int i2 = intList.get(i);
        for (int i3 = i - 1; i3 >= 0; i3--) {
            if (intList.get(i3) != i2) {
                return i3 + 1;
            }
        }
        return 0;
    }

    public static int actualClusterEnd(int[] iArr, int i) {
        int i2 = iArr[i];
        int length = iArr.length;
        do {
            i++;
            if (i >= length) {
                return length;
            }
        } while (iArr[i] == i2);
        return i;
    }

    public static int actualClusterEnd(IntList intList, int i) {
        int i2 = intList.get(i);
        int size = intList.size();
        do {
            i++;
            if (i >= size) {
                return size;
            }
        } while (intList.get(i) == i2);
        return i;
    }
}
