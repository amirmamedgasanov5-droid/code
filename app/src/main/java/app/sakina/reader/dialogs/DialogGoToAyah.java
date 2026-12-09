package app.sakina.reader.dialogs;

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
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.MemorizeScreen;
import app.sakina.reader.MushafPageScreen;
import app.sakina.reader.ImmersiveScreen;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;

public class DialogGoToAyah extends AppCompatDialogFragment implements View.OnClickListener, View.OnTouchListener {
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    int[] kolAya;
    private int maxAya;
    NumberPicker npAya;
    int pos;
    int[] rukus;
    int[] snisPoslan;
    TextView tvTextSuraName;

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Перейти на Аят");
        View inflate = layoutInflater.inflate(R.layout.dialog_go_to_aya, viewGroup, false);
        this.pos = getArguments().getInt("SuraNumber", 1);
        AppLog.d(BookmarksDb.LOG_TAG, "Диалог переданное значение = " + this.pos);
        this.kolAya = getResources().getIntArray(R.array.kol_ayatov);
        this.maxAya = this.kolAya[this.pos];
        String[] stringArray = getResources().getStringArray(R.array.mekka_medinan);
        this.snisPoslan = getResources().getIntArray(R.array.poryadok_snisposlaniya);
        this.rukus = getResources().getIntArray(R.array.kol_ruku_v_sure);
        String str = "<font face=\"sans\"><small>Порядок сниспоcлания - " + this.snisPoslan[this.pos] + "<br/>Темы <i>(руку)</i> - " + this.rukus[this.pos] + "</small></font>";
        this.tvTextSuraName = (TextView) inflate.findViewById(R.id.tvSuraNameChoose);
        this.npAya = (NumberPicker) inflate.findViewById(R.id.PickerNumAya);
        this.tvTextSuraName.setText(Html.fromHtml("<b><u>" + stringArray[this.pos] + "</u><br/><i>" + QuranTextProvider.getInstance(getActivity()).getSursTitles_Transliteration()[this.pos] + "</b> - " + QuranTextProvider.getInstance(getActivity()).getSursTitles_Perevod()[this.pos] + "</i><br/>" + str));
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

    @Override
    public void onClick(View view) {
        this.npAya.clearFocus();
        switch (view.getId()) {
            case R.id.btnLearn /* 2131296367 */:
                startAct(MemorizeScreen.class, this.pos + 1, this.npAya.getValue() - 1);
                break;
            case R.id.btnPapper /* 2131296372 */:
                startAct(MushafPageScreen.class, this.pos + 1, this.npAya.getValue());
                break;
            case R.id.btnPlay /* 2131296373 */:
                startAct(ImmersiveScreen.class, this.pos + 1, this.npAya.getValue() - 1);
                break;
            case R.id.btnRead /* 2131296376 */:
                startAct(SurahListScreen.class, this.pos + 1, this.npAya.getValue() - 1);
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

    @Override
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        AppLog.d(BookmarksDb.LOG_TAG, "Dialog 1: onCancel");
    }

    @Override
    public boolean onTouch(View view, MotionEvent motionEvent) {
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0 || actionMasked == 2) {
            int measuredHeight = view.getMeasuredHeight();
            AppLog.d(BookmarksDb.LOG_TAG, " X=" + y + " suraHeight=" + measuredHeight);
            StringBuilder sb = new StringBuilder();
            sb.append(" Процент=");
            float f = (float) measuredHeight;
            float f2 = y / f;
            sb.append(100.0f * f2);
            AppLog.d(BookmarksDb.LOG_TAG, sb.toString());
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
