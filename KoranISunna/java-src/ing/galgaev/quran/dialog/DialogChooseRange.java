package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import com.google.android.material.bottomsheet.BottomSheetDialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import io.apptik.widget.MultiSlider;
import java.util.ArrayList;
import java.util.LinkedHashSet;

/* loaded from: classes.dex */
public class DialogChooseRange extends BottomSheetDialogFragment implements View.OnClickListener {
    public static final String AYA_END = "end_aya";
    public static final String AYA_START = "bigin_aya";
    public static final String CONFIG = "open_mode";
    public static final String LENGHT_VALUE = "all_lenght";
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    ArrayList<String> arrayStars = new ArrayList<>();
    int config;
    EditText etBegin;
    EditText etEnd;
    private boolean isMultiSliderToch;
    private MultiSlider multiSlider;
    SharedPreferences sPref;

    public interface OnRangeSelectedListener {
        void rangeSelected(int i, int i2, int i3);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDestroyView() {
        if (getDialog() != null && getRetainInstance()) {
            getDialog().setDismissMessage(null);
        }
        super.onDestroyView();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Выберите диапазон");
        View inflate = layoutInflater.inflate(R.layout.quran_zubri_range, viewGroup, false);
        this.sPref = PreferenceManager.getDefaultSharedPreferences(getActivity());
        Button button = (Button) inflate.findViewById(R.id.bt____res_0x7f090065);
        Button button2 = (Button) inflate.findViewById(R.id.bt_cancel);
        this.etBegin = (EditText) inflate.findViewById(R.id.et_start);
        this.etEnd = (EditText) inflate.findViewById(R.id.et_end);
        this.multiSlider = (MultiSlider) inflate.findViewById(R.id.range_slider5);
        this.multiSlider.setMin(1);
        this.isMultiSliderToch = true;
        this.multiSlider.setOnThumbValueChangeListener(new MultiSlider.OnThumbValueChangeListener() { // from class: ing.galgaev.quran.dialog.DialogChooseRange.1
            @Override // io.apptik.widget.MultiSlider.OnThumbValueChangeListener
            public void onValueChanged(MultiSlider multiSlider, MultiSlider.Thumb thumb, int i, int i2) {
                if (DialogChooseRange.this.isMultiSliderToch) {
                    if (i == 0) {
                        DialogChooseRange.this.etBegin.setText(String.valueOf(i2));
                    } else {
                        DialogChooseRange.this.etEnd.setText(String.valueOf(i2));
                    }
                }
            }
        });
        this.etEnd.addTextChangedListener(new TextWatcher() { // from class: ing.galgaev.quran.dialog.DialogChooseRange.2
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                DialogChooseRange.this.isMultiSliderToch = false;
                if (charSequence.length() != 0) {
                    DialogChooseRange.this.multiSlider.getThumb(1).setValue(Integer.parseInt(charSequence.toString()));
                }
                DialogChooseRange.this.isMultiSliderToch = true;
            }
        });
        this.etBegin.addTextChangedListener(new TextWatcher() { // from class: ing.galgaev.quran.dialog.DialogChooseRange.3
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                DialogChooseRange.this.isMultiSliderToch = false;
                if (charSequence.length() != 0) {
                    DialogChooseRange.this.multiSlider.getThumb(0).setValue(Integer.parseInt(charSequence.toString()));
                }
                DialogChooseRange.this.isMultiSliderToch = true;
            }
        });
        this.etEnd.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ing.galgaev.quran.dialog.DialogChooseRange.4
            @Override // android.widget.TextView.OnEditorActionListener
            public boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                if (i != 6) {
                    return false;
                }
                DialogChooseRange.this.multiSlider.getThumb(1).setValue(Integer.parseInt(DialogChooseRange.this.etEnd.getText().toString()));
                DialogChooseRange.this.returnRangeToActivity();
                return false;
            }
        });
        button.setOnClickListener(this);
        button2.setOnClickListener(this);
        return inflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        Bundle arguments = getArguments();
        int i = arguments.getInt(LENGHT_VALUE, 3);
        int i2 = arguments.getInt(AYA_START, 1);
        int i3 = arguments.getInt(AYA_END, i);
        this.config = arguments.getInt(CONFIG, 0);
        this.etBegin.setText(String.valueOf(i2));
        this.etEnd.setText(String.valueOf(i3));
        this.multiSlider.setMax(i);
        this.multiSlider.getThumb(0).setValue(i2);
        this.multiSlider.getThumb(1).setValue(i3);
        super.onResume();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (id == R.id.bt_cancel) {
            dismiss();
        } else {
            if (id != R.id.bt____res_0x7f090065) {
                return;
            }
            returnRangeToActivity();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void returnRangeToActivity() {
        if (this.etBegin.getText().toString().equals("") | this.etEnd.getText().toString().equals("")) {
            Toast.makeText(getActivity(), "Задайте Оба значения", 1);
            return;
        }
        int parseInt = Integer.parseInt(this.etBegin.getText().toString());
        int parseInt2 = Integer.parseInt(this.etEnd.getText().toString());
        if (parseInt2 - parseInt < 0) {
            Toast.makeText(getActivity(), "Последнее значение, должно быть больше первого", 1);
        } else {
            ((OnRangeSelectedListener) getActivity()).rangeSelected(parseInt, parseInt2, this.config);
            dismiss();
        }
    }

    private void savePref() {
        ArrayList arrayList = new ArrayList(new LinkedHashSet(this.arrayStars));
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putBoolean("keyStarsChanged", true);
        edit.putInt("Stars_size", arrayList.size());
        for (int i = 0; i < arrayList.size(); i++) {
            edit.remove(DialogAddStarOldForPage.SPREF_STARS + i);
            edit.putString(DialogAddStarOldForPage.SPREF_STARS + i, (String) arrayList.get(i));
        }
        edit.commit();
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
}
