package app.sakina.reader.dialogs;

import android.content.DialogInterface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.bottomsheet.BottomSheetDialogFragment;
import app.sakina.reader.R;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import io.apptik.widget.MultiSlider;

public class DialogShareRange extends BottomSheetDialogFragment implements View.OnClickListener {
    public static final String AYA_NUM = "open_aya";
    public static final String SURA_NUM = "open_sura";

    @Override
    public void onClick(View view) {
    }

    @Override
    public void onResume() {
        super.onResume();
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Выберите аяты");
        View inflate = layoutInflater.inflate(R.layout.dialog_range_share, viewGroup, false);
        Bundle arguments = getArguments();
        int i = arguments.getInt(SURA_NUM, 1);
        int i2 = arguments.getInt(AYA_NUM, 1);
        int[] kol_aya_v_surah = QuranTextProvider.getInstance(getActivity()).getKol_aya_v_surah();
        MultiSlider multiSlider = (MultiSlider) inflate.findViewById(R.id.range_slider5);
        multiSlider.setMax(kol_aya_v_surah[i - 1]);
        multiSlider.getThumb(0).setValue(i2);
        multiSlider.getThumb(1).setValue(i2);
        multiSlider.setOnThumbValueChangeListener(new MultiSlider.OnThumbValueChangeListener() {
            @Override
            public void onValueChanged(MultiSlider multiSlider2, MultiSlider.Thumb thumb, int i3, int i4) {
                if (i3 == 0) {
                    AppLog.d(AppLog.MY_LOGS, "val 1 " + i4);
                    return;
                }
                AppLog.d(AppLog.MY_LOGS, "val 2 " + i4);
            }
        });
        return inflate;
    }

    @Override
    public void onDestroyView() {
        if (getDialog() != null && getRetainInstance()) {
            getDialog().setDismissMessage(null);
        }
        super.onDestroyView();
    }

    @Override
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        AppLog.d(AppLog.MY_LOGS, "Dialog share range: onCancel");
    }
}
