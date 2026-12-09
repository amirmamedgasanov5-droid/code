package com.mta.tehreer.sfnt;

/* loaded from: classes.dex */
public enum ShapingOrder {
    FORWARD(0),
    BACKWARD(1);

    final int value;

    ShapingOrder(int i) {
        this.value = i;
    }

    static ShapingOrder valueOf(int i) {
        for (ShapingOrder shapingOrder : values()) {
            if (shapingOrder.value == i) {
                return shapingOrder;
            }
        }
        return null;
    }
}
