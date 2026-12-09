package com.google.android.gms.common.data;

import com.mta.tehreer.internal.layout.RunCollection;
import java.util.ArrayList;
import java.util.Iterator;

/* loaded from: classes.dex */
public final class FreezableUtils {
    public static <T, E extends Freezable<T>> ArrayList<T> freeze(ArrayList<E> arrayList) {
        RunCollection runCollection = (ArrayList<T>) new ArrayList(arrayList.size());
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            runCollection.add(arrayList.get(i).freeze());
        }
        return runCollection;
    }

    public static <T, E extends Freezable<T>> ArrayList<T> freeze(E[] eArr) {
        RunCollection runCollection = (ArrayList<T>) new ArrayList(eArr.length);
        for (E e : eArr) {
            runCollection.add(e.freeze());
        }
        return runCollection;
    }

    public static <T, E extends Freezable<T>> ArrayList<T> freezeIterable(Iterable<E> iterable) {
        RunCollection runCollection = (ArrayList<T>) new ArrayList();
        Iterator<E> it = iterable.iterator();
        while (it.hasNext()) {
            runCollection.add(it.next().freeze());
        }
        return runCollection;
    }
}
