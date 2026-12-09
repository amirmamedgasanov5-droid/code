package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.Html;
import android.view.LayoutInflater;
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
import com.mta.tehreer.unicode.Script;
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

    /* JADX INFO: Access modifiers changed from: private */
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

    /* JADX WARN: Code restructure failed: missing block: B:10:0x0017, code lost:
    
        if (r9 == 6) goto L26;
     */
    @Override // android.view.View.OnTouchListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean onTouch(android.view.View r8, android.view.MotionEvent r9) {
        /*
            r7 = this;
            float r0 = r9.getY()
            int r9 = r9.getActionMasked()
            r1 = 1
            if (r9 == 0) goto L93
            r2 = 2131297211(0x7f0903bb, float:1.821236E38)
            if (r9 == r1) goto L7d
            r3 = 2
            if (r9 == r3) goto L1b
            r0 = 5
            if (r9 == r0) goto L93
            r0 = 6
            if (r9 == r0) goto L7d
            goto L93
        L1b:
            int r9 = r8.getMeasuredHeight()
            java.lang.StringBuilder r3 = new java.lang.StringBuilder
            r3.<init>()
            java.lang.String r4 = " X="
            r3.append(r4)
            r3.append(r0)
            java.lang.String r4 = " suraHeight="
            r3.append(r4)
            r3.append(r9)
            java.lang.String r3 = r3.toString()
            java.lang.String r4 = "myLogs"
            ing.galgaev.quran.common.Log.d(r4, r3)
            java.lang.StringBuilder r3 = new java.lang.StringBuilder
            r3.<init>()
            java.lang.String r5 = " Процент="
            r3.append(r5)
            float r9 = (float) r9
            float r5 = r0 / r9
            r6 = 1120403456(0x42c80000, float:100.0)
            float r6 = r6 * r5
            r3.append(r6)
            java.lang.String r3 = r3.toString()
            ing.galgaev.quran.common.Log.d(r4, r3)
            r3 = 0
            int r9 = (r0 > r9 ? 1 : (r0 == r9 ? 0 : -1))
            if (r9 > 0) goto L5f
            r9 = 1
            goto L60
        L5f:
            r9 = 0
        L60:
            r4 = 0
            int r0 = (r0 > r4 ? 1 : (r0 == r4 ? 0 : -1))
            if (r0 <= 0) goto L66
            r3 = 1
        L66:
            r9 = r9 & r3
            if (r9 == 0) goto L93
            int r8 = r8.getId()
            if (r8 != r2) goto L79
            android.widget.NumberPicker r8 = r7.npSura
            int r9 = r7.getSuraFromCoordinate(r5)
            r8.setValue(r9)
            goto L93
        L79:
            r7.getAyaFromCoordinate(r5)
            goto L93
        L7d:
            int r8 = r8.getId()
            if (r8 != r2) goto L93
            android.widget.TextSwitcher r8 = r7.tvTextSuraName
            int r9 = r7.posSura
            int r9 = r9 - r1
            java.lang.String r9 = r7.getSuraInfo(r9)
            android.text.Spanned r9 = android.text.Html.fromHtml(r9)
            r8.setText(r9)
        L93:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.dialog.DialogGoTo.onTouch(android.view.View, android.view.MotionEvent):boolean");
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
                DialogGoTo.this.scroll.fullScroll(Script.OLD_HUNGARIAN);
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

    /* JADX INFO: Access modifiers changed from: private */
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
}
