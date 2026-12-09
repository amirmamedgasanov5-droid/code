package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.NumberPicker;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatDialogFragment;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.Q_Naizust;
import ing.galgaev.quran.Q_PaperPage;
import ing.galgaev.quran.Q_VisualAya;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class DialogGoToAya extends AppCompatDialogFragment implements View.OnClickListener, View.OnTouchListener {
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    int[] kolAya;
    private int maxAya;
    NumberPicker npAya;
    int pos;
    int[] rukus;
    int[] snisPoslan;
    TextView tvTextSuraName;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Перейти на Аят");
        View inflate = layoutInflater.inflate(R.layout.dialog_go_to_aya, viewGroup, false);
        this.pos = getArguments().getInt("SuraNumber", 1);
        Log.d(DB_GBookmarks.LOG_TAG, "Диалог переданное значение = " + this.pos);
        this.kolAya = getResources().getIntArray(R.array.kol_ayatov);
        this.maxAya = this.kolAya[this.pos];
        String[] stringArray = getResources().getStringArray(R.array.mekka_medinan);
        this.snisPoslan = getResources().getIntArray(R.array.poryadok_snisposlaniya);
        this.rukus = getResources().getIntArray(R.array.kol_ruku_v_sure);
        String str = "<font face=\"sans\"><small>Порядок сниспоcлания - " + this.snisPoslan[this.pos] + "<br/>Темы <i>(руку)</i> - " + this.rukus[this.pos] + "</small></font>";
        this.tvTextSuraName = (TextView) inflate.findViewById(R.id.tvSuraNameChoose);
        this.npAya = (NumberPicker) inflate.findViewById(R.id.PickerNumAya);
        this.tvTextSuraName.setText(Html.fromHtml("<b><u>" + stringArray[this.pos] + "</u><br/><i>" + KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration()[this.pos] + "</b> - " + KoranResInst.getInstance(getActivity()).getSursTitles_Perevod()[this.pos] + "</i><br/>" + str));
        this.npAya.setMinValue(1);
        this.npAya.setMaxValue(this.maxAya);
        this.npAya.setValue(1);
        this.npAya.setWrapSelectorWheel(true);
        TextView textView = (TextView) inflate.findViewById(R.id.tvAyaEnd);
        StringBuilder sb = new StringBuilder();
        sb.append("");
        sb.append(this.maxAya);
        textView.setText(sb.toString());
        Button button = (Button) inflate.findViewById(R.id.btnRead);
        Button button2 = (Button) inflate.findViewById(R.id.btnPlay);
        Button button3 = (Button) inflate.findViewById(R.id.btnLearn);
        Button button4 = (Button) inflate.findViewById(R.id.btnPapper);
        button.setOnClickListener(this);
        button2.setOnClickListener(this);
        button3.setOnClickListener(this);
        button4.setOnClickListener(this);
        inflate.findViewById(R.id.viewAyaToch).setOnTouchListener(this);
        return inflate;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.npAya.clearFocus();
        switch (view.getId()) {
            case R.id.btnLearn /* 2131296367 */:
                startAct(Q_Naizust.class, this.pos + 1, this.npAya.getValue() - 1);
                break;
            case R.id.btnPapper /* 2131296372 */:
                startAct(Q_PaperPage.class, this.pos + 1, this.npAya.getValue());
                break;
            case R.id.btnPlay /* 2131296373 */:
                startAct(Q_VisualAya.class, this.pos + 1, this.npAya.getValue() - 1);
                break;
            case R.id.btnRead /* 2131296376 */:
                startAct(Q_ListMiX.class, this.pos + 1, this.npAya.getValue() - 1);
                break;
        }
        dismiss();
    }

    void startAct(Class cls, int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), cls);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2);
        startActivity(intent);
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        Log.d(DB_GBookmarks.LOG_TAG, "Dialog 1: onCancel");
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0 || actionMasked == 2) {
            int measuredHeight = view.getMeasuredHeight();
            Log.d(DB_GBookmarks.LOG_TAG, " X=" + y + " suraHeight=" + measuredHeight);
            StringBuilder sb = new StringBuilder();
            sb.append(" Процент=");
            float f = (float) measuredHeight;
            float f2 = y / f;
            sb.append(100.0f * f2);
            Log.d(DB_GBookmarks.LOG_TAG, sb.toString());
            if ((y <= f) & (y > 0.0f)) {
                getAyaFromCoordinate(f2);
            }
        }
        return true;
    }

    int getAyaFromCoordinate(float f) {
        int i = this.maxAya;
        int i2 = ((int) (i * f)) + 1;
        if (i2 > i) {
            i2 = i;
        }
        this.npAya.setValue(i2);
        return i2;
    }
}
