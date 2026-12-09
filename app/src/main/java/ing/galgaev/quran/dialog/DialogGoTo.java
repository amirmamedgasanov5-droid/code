package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.Button;
import android.widget.NumberPicker;
import android.widget.ScrollView;
import android.widget.TextSwitcher;
import android.widget.TextView;
import android.widget.ViewSwitcher;
import androidx.appcompat.app.AppCompatDialogFragment;
import androidx.core.view.KeyEventDispatcher;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.Q_Naizust;
import ing.galgaev.quran.Q_PaperPage;
import ing.galgaev.quran.Q_VisualAya;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.Panel_Construction;

/* loaded from: classes.dex */
public class DialogGoTo extends AppCompatDialogFragment implements View.OnClickListener, ViewSwitcher.ViewFactory, View.OnTouchListener {
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    int[] kolAya;
    int maxAya;
    String[] mesto;
    NumberPicker npAya;
    NumberPicker npSura;
    int posSura;
    int[] rukus;
    ScrollView scroll;
    int[] snisPoslan;
    onSomeEventListener someEventListener;
    View tochAya;
    View tochSura;
    private TextView tvEndAya;
    TextSwitcher tvTextSuraName;

    public interface onSomeEventListener {
        void someEvent(int i, int i2);
    }

    public void setTochVieAyawMax(int i) {
        this.maxAya = this.kolAya[i];
        this.npAya.setMaxValue(this.maxAya);
        this.tvEndAya.setText(this.maxAya + "");
    }

    int getSuraFromCoordinate(float f) {
        int i = ((int) (f * 114.0f)) + 1;
        if (i > 114) {
            i = 114;
        }
        this.posSura = i;
        setTochVieAyawMax(i - 1);
        return i;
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


    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle(Panel_Construction.GO_TO);
        View inflate = layoutInflater.inflate(R.layout.dialog_go_to, viewGroup, false);
        Bundle arguments = getArguments();
        int i = arguments.getInt("SuraNumber", 1);
        int i2 = arguments.getInt("AyaNumber", -1);
        Log.d(DB_GBookmarks.LOG_TAG, "Диалог переданное значение СУРА = " + i);
        Log.d(DB_GBookmarks.LOG_TAG, "Диалог переданное значение AYA = " + i2);
        this.kolAya = getResources().getIntArray(R.array.kol_ayatov);
        this.mesto = getResources().getStringArray(R.array.mekka_medinan);
        this.snisPoslan = getResources().getIntArray(R.array.poryadok_snisposlaniya);
        this.rukus = getResources().getIntArray(R.array.kol_ruku_v_sure);
        this.scroll = (ScrollView) inflate.findViewById(R.id.scrollKaretkaView);
        this.scroll.post(new Runnable() { // from class: ing.galgaev.quran.dialog.DialogGoTo.1
            @Override // java.lang.Runnable
            public void run() {
                DialogGoTo.this.scroll.fullScroll(130);
            }
        });
        this.tvTextSuraName = (TextSwitcher) inflate.findViewById(R.id.tvSuraNameOnChoosePicker);
        this.tvTextSuraName.setFactory(this);
        Animation loadAnimation = AnimationUtils.loadAnimation(getActivity(), android.R.anim.slide_in_left);
        Animation loadAnimation2 = AnimationUtils.loadAnimation(getActivity(), android.R.anim.slide_out_right);
        this.tvTextSuraName.setInAnimation(loadAnimation);
        this.tvTextSuraName.setOutAnimation(loadAnimation2);
        this.npSura = (NumberPicker) inflate.findViewById(R.id.PickerNumberSura);
        this.npAya = (NumberPicker) inflate.findViewById(R.id.PickerNumberAya);
        this.npSura.setMinValue(1);
        this.npSura.setMaxValue(114);
        this.npSura.setValue(i);
        this.npSura.setWrapSelectorWheel(true);
        int i3 = i - 1;
        this.tvTextSuraName.setText(Html.fromHtml(getSuraInfo(i3)));
        this.tvEndAya = (TextView) inflate.findViewById(R.id.tvAyaEnd);
        setTochVieAyawMax(i3);
        this.npAya.setMinValue(1);
        this.npAya.setWrapSelectorWheel(true);
        this.npSura.setOnValueChangedListener(new NumberPicker.OnValueChangeListener() { // from class: ing.galgaev.quran.dialog.DialogGoTo.2
            @Override // android.widget.NumberPicker.OnValueChangeListener
            public void onValueChange(NumberPicker numberPicker, int i4, int i5) {
                int i6 = i5 - 1;
                DialogGoTo.this.tvTextSuraName.setText(Html.fromHtml(DialogGoTo.this.getSuraInfo(i6)));
                DialogGoTo.this.setTochVieAyawMax(i6);
            }
        });
        Button button = (Button) inflate.findViewById(R.id.btnRead);
        Button button2 = (Button) inflate.findViewById(R.id.btnLearn);
        Button button3 = (Button) inflate.findViewById(R.id.btnPlay);
        Button button4 = (Button) inflate.findViewById(R.id.btnPapper);
        button.setOnClickListener(this);
        button2.setOnClickListener(this);
        button3.setOnClickListener(this);
        button4.setOnClickListener(this);
        if (i2 != -1) {
            this.npSura.clearFocus();
            this.npAya.clearFocus();
            this.npAya.setValue(i2 + 1);
            button.requestFocus();
        }
        inflate.findViewById(R.id.viewSuraToch).setOnTouchListener(this);
        inflate.findViewById(R.id.viewAyaToch).setOnTouchListener(this);
        return inflate;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.npSura.clearFocus();
        this.npAya.clearFocus();
        Intent intent = new Intent();
        switch (view.getId()) {
            case R.id.btnLearn /* 2131296367 */:
                intent.setClass(getActivity(), Q_Naizust.class);
                intent.putExtra("nomerSuri", this.npSura.getValue());
                intent.putExtra("nomerAya", this.npAya.getValue() - 1);
                startActivity(intent);
                break;
            case R.id.btnPapper /* 2131296372 */:
                intent.setClass(getActivity(), Q_PaperPage.class);
                intent.putExtra("nomerSuri", this.npSura.getValue());
                intent.putExtra("nomerAya", this.npAya.getValue());
                startActivity(intent);
                break;
            case R.id.btnPlay /* 2131296373 */:
                intent.setClass(getActivity(), Q_VisualAya.class);
                intent.putExtra("nomerSuri", this.npSura.getValue());
                intent.putExtra("nomerAya", this.npAya.getValue() - 1);
                startActivity(intent);
                break;
            case R.id.btnRead /* 2131296376 */:
                KeyEventDispatcher.Component activity = getActivity();
                if (activity instanceof onSomeEventListener) {
                    Log.d(DB_GBookmarks.LOG_TAG, "onSomeEventListener есть такой интерфейс. аят=" + this.npAya.getValue());
                    ((onSomeEventListener) activity).someEvent(this.npSura.getValue(), this.npAya.getValue());
                    break;
                } else {
                    Log.d(DB_GBookmarks.LOG_TAG, "Нету интерфейса значит не листмикс интерфейс");
                    intent.setClass(getActivity(), Q_ListMiX.class);
                    intent.putExtra("nomerSuri", this.npSura.getValue());
                    intent.putExtra("nomerAya", this.npAya.getValue() - 1);
                    startActivity(intent);
                    break;
                }
        }
        dismiss();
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

    public String getSuraInfo(int i) {
        return "<b>" + KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration()[i] + "</b> - " + this.mesto[i] + "<br/><i>" + KoranResInst.getInstance(getActivity()).getSursTitles_Perevod()[i] + "</i><br/>" + ("<font face=\"sans\"><small>Порядок сниспоcлания - " + this.snisPoslan[i] + "<br/>Темы <i>(руку)</i> - " + this.rukus[i] + "</small></font>");
    }

    @Override // android.widget.ViewSwitcher.ViewFactory
    public View makeView() {
        Log.d(DB_GBookmarks.LOG_TAG, "makeView");
        TextView textView = new TextView(getActivity());
        textView.setGravity(17);
        textView.setTypeface(Typeface.SERIF);
        return textView;
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        NumberPicker numberPicker = view.getId() == R.id.viewSuraToch ? this.npSura : this.npAya;
        this.scroll.requestDisallowInterceptTouchEvent(true);
        numberPicker.dispatchTouchEvent(motionEvent);
        return true;
    }
}
