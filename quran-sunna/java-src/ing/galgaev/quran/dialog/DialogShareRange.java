package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.bottomsheet.BottomSheetDialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import io.apptik.widget.MultiSlider;

/* loaded from: classes.dex */
public class DialogShareRange extends BottomSheetDialogFragment implements View.OnClickListener {
    public static final String AYA_NUM = "open_aya";
    public static final String SURA_NUM = "open_sura";

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Выберите аяты");
        View inflate = layoutInflater.inflate(R.layout.dialog_range_share, viewGroup, false);
        Bundle arguments = getArguments();
        int i = arguments.getInt(SURA_NUM, 1);
        int i2 = arguments.getInt(AYA_NUM, 1);
        int[] kol_aya_v_surah = KoranResInst.getInstance(getActivity()).getKol_aya_v_surah();
        MultiSlider multiSlider = (MultiSlider) inflate.findViewById(R.id.range_slider5);
        multiSlider.setMax(kol_aya_v_surah[i - 1]);
        multiSlider.getThumb(0).setValue(i2);
        multiSlider.getThumb(1).setValue(i2);
        multiSlider.setOnThumbValueChangeListener(new MultiSlider.OnThumbValueChangeListener() { // from class: ing.galgaev.quran.dialog.DialogShareRange.1
            @Override // io.apptik.widget.MultiSlider.OnThumbValueChangeListener
            public void onValueChanged(MultiSlider multiSlider2, MultiSlider.Thumb thumb, int i3, int i4) {
                if (i3 == 0) {
                    Log.d(Log.MY_LOGS, "val 1 " + i4);
                    return;
                }
                Log.d(Log.MY_LOGS, "val 2 " + i4);
            }
        });
        return inflate;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDestroyView() {
        if (getDialog() != null && getRetainInstance()) {
            getDialog().setDismissMessage(null);
        }
        super.onDestroyView();
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        Log.d(Log.MY_LOGS, "Dialog share range: onCancel");
    }
}
