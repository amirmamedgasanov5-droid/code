package com.example.android.common.logger;

/* loaded from: classes.dex */
public class MessageOnlyLogFilter implements LogNode {
    LogNode mNext;

    public MessageOnlyLogFilter(LogNode logNode) {
        this.mNext = logNode;
    }

    public MessageOnlyLogFilter() {
    }

    @Override // com.example.android.common.logger.LogNode
    public void println(int i, String str, String str2, Throwable th) {
        if (this.mNext != null) {
            getNext().println(-1, null, str2, null);
        }
    }

    public LogNode getNext() {
        return this.mNext;
    }

    public void setNext(LogNode logNode) {
        this.mNext = logNode;
    }
}
