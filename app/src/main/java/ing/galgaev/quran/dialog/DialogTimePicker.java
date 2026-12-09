package ing.galgaev.quran.dialog;

import android.app.Dialog;
import android.app.TimePickerDialog;
import android.content.Intent;
import android.os.Bundle;
import android.text.format.DateFormat;
import android.widget.TimePicker;
import androidx.fragment.app.DialogFragment;
import java.util.Calendar;

/* loaded from: classes.dex */
public class DialogTimePicker extends DialogFragment implements TimePickerDialog.OnTimeSetListener {
    public static final String TAG_HOUR_SELECTED = "hourOfDay";
    public static final String TAG_MINUTE_SELECTED = "minute";

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        Calendar calendar = Calendar.getInstance();
        return new TimePickerDialog(getActivity(), this, calendar.get(11), calendar.get(12), DateFormat.is24HourFormat(getActivity()));
    }

    @Override // android.app.TimePickerDialog.OnTimeSetListener
    public void onTimeSet(TimePicker timePicker, int i, int i2) {
        Intent intent = new Intent();
        intent.putExtra(TAG_HOUR_SELECTED, i);
        intent.putExtra(TAG_MINUTE_SELECTED, i2);
        getTargetFragment().onActivityResult(getTargetRequestCode(), -1, intent);
    }
}
