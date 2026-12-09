package com.example.android.common.logger;

import android.app.Activity;
import android.content.Context;
import android.util.AttributeSet;
import android.widget.TextView;

/* loaded from: classes.dex */
public class LogView extends TextView implements LogNode {
    LogNode mNext;

    public LogView(Context context) {
        super(context);
    }

    public LogView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public LogView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // com.example.android.common.logger.LogNode
    public void println(int i, String str, String str2, Throwable th) {
        String str3;
        switch (i) {
            case 2:
                str3 = "VERBOSE";
                break;
            case 3:
                str3 = "DEBUG";
                break;
            case 4:
                str3 = "INFO";
                break;
            case 5:
                str3 = "WARN";
                break;
            case 6:
                str3 = "ERROR";
                break;
            case 7:
                str3 = "ASSERT";
                break;
            default:
                str3 = null;
                break;
        }
        String stackTraceString = th != null ? android.util.Log.getStackTraceString(th) : null;
        final StringBuilder sb = new StringBuilder();
        appendIfNotNull(sb, str3, "\t");
        appendIfNotNull(sb, str, "\t");
        appendIfNotNull(sb, str2, "\t");
        appendIfNotNull(sb, stackTraceString, "\t");
        ((Activity) getContext()).runOnUiThread(new Thread(new Runnable() { // from class: com.example.android.common.logger.LogView.1
            @Override // java.lang.Runnable
            public void run() {
                LogView.this.appendToLog(sb.toString());
            }
        }));
        LogNode logNode = this.mNext;
        if (logNode != null) {
            logNode.println(i, str, str2, th);
        }
    }

    public LogNode getNext() {
        return this.mNext;
    }

    public void setNext(LogNode logNode) {
        this.mNext = logNode;
    }

    private StringBuilder appendIfNotNull(StringBuilder sb, String str, String str2) {
        if (str != null) {
            if (str.length() == 0) {
                str2 = "";
            }
            sb.append(str);
            sb.append(str2);
        }
        return sb;
    }

    public void appendToLog(String str) {
        append("\n" + str);
    }
}
