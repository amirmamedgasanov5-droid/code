package ing.galgaev.quran.dialog;

import android.app.DatePickerDialog;
import android.app.Dialog;
import android.content.Intent;
import android.os.Bundle;
import android.widget.DatePicker;
import androidx.fragment.app.DialogFragment;
import java.util.Calendar;

/* loaded from: classes.dex */
public class DialogDatePicker extends DialogFragment implements DatePickerDialog.OnDateSetListener {
    public static final String TAG_DAY_SELECTED = "dayOfMonth";
    public static final String TAG_MONTH_SELECTED = "monthOfYear";
    public static final String TAG_YEAR_SELECTED = "year";

    public static DialogDatePicker newInstance(DatePicker datePicker, int i, int i2, int i3) {
        Bundle bundle = new Bundle();
        DialogDatePicker dialogDatePicker = new DialogDatePicker();
        dialogDatePicker.setArguments(bundle);
        return dialogDatePicker;
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        Calendar calendar = Calendar.getInstance();
        return new DatePickerDialog(getActivity(), this, calendar.get(1), calendar.get(2), calendar.get(5));
    }

    @Override // android.app.DatePickerDialog.OnDateSetListener
    public void onDateSet(DatePicker datePicker, int i, int i2, int i3) {
        Intent intent = new Intent();
        intent.putExtra(TAG_YEAR_SELECTED, i);
        intent.putExtra(TAG_MONTH_SELECTED, i2);
        intent.putExtra(TAG_DAY_SELECTED, i3);
        getTargetFragment().onActivityResult(getTargetRequestCode(), -1, intent);
    }
}
