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
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class DialogDuaAddTextQuran extends AppCompatDialogFragment implements View.OnClickListener, ViewSwitcher.ViewFactory, View.OnTouchListener {
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    int[] kolAya;
    int maxAya;
    String[] mesto;
    NumberPicker npAya;
    NumberPicker npSura;
    int posAya;
    int posSura;
    int[] rukus;
    ScrollView scroll;
    int[] snisPoslan;
    int textVer;
    private TextView tvEndAya;
    TextSwitcher tvTextSuraName;

    static DialogDuaAddTextQuran newInstance(int i, int i2) {
        DialogDuaAddTextQuran dialogDuaAddTextQuran = new DialogDuaAddTextQuran();
        Bundle bundle = new Bundle();
        bundle.putInt("nomerSuri", i);
        bundle.putInt("nomerAya", i2);
        dialogDuaAddTextQuran.setArguments(bundle);
        return dialogDuaAddTextQuran;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Добавить Аят");
        View inflate = layoutInflater.inflate(R.layout.dialog_add_quran_in_user_dua, viewGroup, false);
        Bundle arguments = getArguments();
        int i = arguments.getInt("nomerSuri", 1);
        int i2 = arguments.getInt("nomerAya", -1);
        this.kolAya = getResources().getIntArray(R.array.kol_ayatov);
        this.mesto = getResources().getStringArray(R.array.mekka_medinan);
        this.snisPoslan = getResources().getIntArray(R.array.poryadok_snisposlaniya);
        this.rukus = getResources().getIntArray(R.array.kol_ruku_v_sure);
        this.scroll = (ScrollView) inflate.findViewById(R.id.scrollKaretkaView);
        this.scroll.post(new Runnable() { // from class: ing.galgaev.quran.dialog.DialogDuaAddTextQuran.1
            @Override // java.lang.Runnable
            public void run() {
                DialogDuaAddTextQuran.this.scroll.fullScroll(130);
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
        this.npSura.setOnValueChangedListener(new NumberPicker.OnValueChangeListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddTextQuran.2
            @Override // android.widget.NumberPicker.OnValueChangeListener
            public void onValueChange(NumberPicker numberPicker, int i4, int i5) {
                int i6 = i5 - 1;
                DialogDuaAddTextQuran.this.tvTextSuraName.setText(Html.fromHtml(DialogDuaAddTextQuran.this.getSuraInfo(i6)));
                DialogDuaAddTextQuran.this.setTochVieAyawMax(i6);
            }
        });
        this.textVer = getTargetRequestCode();
        Button button = (Button) inflate.findViewById(R.id.btnAdd);
        button.setOnClickListener(this);
        button.requestFocus();
        ((Button) inflate.findViewById(R.id.btnCancel)).setOnClickListener(this);
        if (i2 != -1) {
            this.npSura.clearFocus();
            this.npAya.clearFocus();
            this.npAya.setValue(i2 + 1);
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
        int id = view.getId();
        if (id == R.id.btnAdd) {
            intent.putExtra("nomerSuri", this.npSura.getValue());
            intent.putExtra("nomerAya", this.npAya.getValue() - 1);
            getTargetFragment().onActivityResult(this.textVer, -1, intent);
            dismiss();
        } else if (id == R.id.btnCancel) {
            Log.d(DB_GBookmarks.LOG_TAG, " ОТМЕНА ");
            getTargetFragment().onActivityResult(this.textVer, 0, intent);
            dismiss();
        }
        dismiss();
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
        return "<b>" + KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration()[i] + "</b> - <i>" + KoranResInst.getInstance(getActivity()).getSursTitles_Perevod()[i];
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
