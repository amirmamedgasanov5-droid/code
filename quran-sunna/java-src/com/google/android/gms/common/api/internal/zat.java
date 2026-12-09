package com.google.android.gms.common.api.internal;

import java.util.concurrent.locks.Lock;

/* loaded from: classes.dex */
final class zat implements Runnable {
    private final /* synthetic */ zas zaep;

    zat(zas zasVar) {
        this.zaep = zasVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Lock lock;
        Lock lock2;
        lock = this.zaep.zaen;
        lock.lock();
        try {
            this.zaep.zax();
        } finally {
            lock2 = this.zaep.zaen;
            lock2.unlock();
        }
    }
}
