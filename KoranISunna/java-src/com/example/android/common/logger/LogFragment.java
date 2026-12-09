package com.example.android.common.logger;

import android.R;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ScrollView;
import androidx.fragment.app.Fragment;
import com.mta.tehreer.unicode.Script;

/* loaded from: classes.dex */
public class LogFragment extends Fragment {
    private LogView mLogView;
    private ScrollView mScrollView;

    public View inflateViews() {
        this.mScrollView = new ScrollView(getActivity());
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -1);
        this.mScrollView.setLayoutParams(layoutParams);
        this.mLogView = new LogView(getActivity());
        ViewGroup.LayoutParams layoutParams2 = new ViewGroup.LayoutParams(layoutParams);
        layoutParams2.height = -2;
        this.mLogView.setLayoutParams(layoutParams2);
        this.mLogView.setClickable(true);
        this.mLogView.setFocusable(true);
        this.mLogView.setTypeface(Typeface.MONOSPACE);
        double d = getResources().getDisplayMetrics().density;
        double d2 = 16;
        Double.isNaN(d2);
        Double.isNaN(d);
        int i = (int) ((d2 * d) + 0.5d);
        this.mLogView.setPadding(i, i, i, i);
        this.mLogView.setCompoundDrawablePadding(i);
        this.mLogView.setGravity(80);
        this.mLogView.setTextAppearance(getActivity(), R.style.TextAppearance.Holo.Medium);
        this.mScrollView.addView(this.mLogView);
        return this.mScrollView;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflateViews = inflateViews();
        this.mLogView.addTextChangedListener(new TextWatcher() { // from class: com.example.android.common.logger.LogFragment.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                LogFragment.this.mScrollView.fullScroll(Script.OLD_HUNGARIAN);
            }
        });
        return inflateViews;
    }

    public LogView getLogView() {
        return this.mLogView;
    }
}
