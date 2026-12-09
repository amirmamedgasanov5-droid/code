package ing.galgaev.quran.dialog;

import android.app.Dialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.text.Editable;
import android.text.Html;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.RelativeLayout;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.Switch;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.DialogFragment;
import com.google.android.material.textfield.TextInputLayout;
import ing.galgaev.quran.Notif.Notif_Scheduler;
import ing.galgaev.quran.Notif.Notif_loader;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.database.DB_Dua_Add;
import ing.galgaev.quran.objects.ModelTask;
import ing.galgaev.quran.saview.VaiToast;
import java.util.Arrays;
import java.util.Calendar;

/* loaded from: classes.dex */
public class ReminderEditTaskDialogFragment extends DialogFragment {
    private Calendar calendar;
    private EditingTaskListener editingTaskListener;
    private EditText etDate;
    private EditText etTime;
    private boolean isFirstSpinners_Initialization;
    private ModelTask task;
    private TextInputLayout tilDate;
    private TextView tvHijra;

    public interface EditingTaskListener {
        void onTaskEdited(ModelTask modelTask);
    }

    public static ReminderEditTaskDialogFragment newInstance(ModelTask modelTask) {
        ReminderEditTaskDialogFragment reminderEditTaskDialogFragment = new ReminderEditTaskDialogFragment();
        Bundle bundle = new Bundle();
        bundle.putString("title", modelTask.getTitle());
        bundle.putInt(Notif_Scheduler.KEY_TYPE, modelTask.getType());
        bundle.putInt("action", modelTask.getAction());
        bundle.putInt("repeat", modelTask.getRepeatMode());
        bundle.putInt("minutesPlus", modelTask.getMinutesPlus());
        bundle.putInt("intWeekDays", modelTask.getIntDaysWeek());
        bundle.putLong(DB_Dua_Add.DUA_COL_DATE, modelTask.getDate());
        bundle.putInt("priority", modelTask.getPriority());
        bundle.putInt("preferences", modelTask.getPreferences());
        bundle.putLong(Notif_Scheduler.KEY_ID_TIME, modelTask.getTimeStamp());
        bundle.putString("link", modelTask.getLink());
        reminderEditTaskDialogFragment.setArguments(bundle);
        return reminderEditTaskDialogFragment;
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        this.editingTaskListener = (EditingTaskListener) getActivity();
        Bundle arguments = getArguments();
        String string = arguments.getString("title");
        int i = arguments.getInt(Notif_Scheduler.KEY_TYPE, 0);
        int i2 = arguments.getInt("action", 0);
        int i3 = arguments.getInt("repeat", 0);
        int i4 = arguments.getInt("minutesPlus", 0);
        int i5 = arguments.getInt("intWeekDays", 0);
        long j = arguments.getLong(DB_Dua_Add.DUA_COL_DATE, 0L);
        int i6 = arguments.getInt("priority", 0);
        long j2 = arguments.getLong(Notif_Scheduler.KEY_ID_TIME, 0L);
        String string2 = arguments.getString("link");
        int i7 = arguments.getInt("preferences", 0);
        Log.d(Log.MY_LOGS, i3 + " repeat mode");
        Log.d(Log.MY_LOGS, "intWeekDays - Дни недели число " + i5);
        Log.d(Log.MY_LOGS, " time_stamp " + j2);
        this.task = new ModelTask(string, i, i2, i3, i4, i5, j, i6, 0, j2, string2, i7);
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle(R.string.dialog_editing_title);
        View inflate = getActivity().getLayoutInflater().inflate(R.layout.reminder_edit_task, (ViewGroup) null);
        final TextInputLayout textInputLayout = (TextInputLayout) inflate.findViewById(R.id.tilDialogTaskTitle);
        final EditText editText = textInputLayout.getEditText();
        this.tilDate = (TextInputLayout) inflate.findViewById(R.id.tilDialogTaskDate);
        this.etDate = this.tilDate.getEditText();
        TextInputLayout textInputLayout2 = (TextInputLayout) inflate.findViewById(R.id.tilDialogTaskTime);
        this.etTime = textInputLayout2.getEditText();
        editText.setText(this.task.getTitle());
        editText.setSelection(editText.length());
        this.calendar = Calendar.getInstance();
        if (this.task.getDate() != 0) {
            this.calendar.setTimeInMillis(this.task.getDate());
        }
        textInputLayout.setHint(getResources().getString(R.string.task_title));
        this.tilDate.setHint(getResources().getString(R.string.task_date));
        textInputLayout2.setHint(getResources().getString(R.string.task_time));
        builder.setView(inflate);
        Log.d(Log.MY_LOGS, "3 Год " + this.calendar.get(1) + " месяц " + this.calendar.get(2) + " День " + this.calendar.get(5) + " время " + this.calendar.get(10) + ":" + this.calendar.get(12));
        this.isFirstSpinners_Initialization = true;
        uiSpinnerRepeat(inflate);
        uiSpinnerType(inflate);
        uiSpinnerColor(inflate);
        uiOtherPreferences(inflate);
        firstValuesUI();
        this.etDate.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ReminderEditTaskDialogFragment.this.showDialogSelect_Data();
            }
        });
        this.etTime.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ReminderEditTaskDialogFragment.this.showDialogSelect_Time();
            }
        });
        builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i8) {
                if (ReminderEditTaskDialogFragment.this.task.getDate() != 0) {
                    new VaiToast(ReminderEditTaskDialogFragment.this.getActivity(), "Напоминание перестроено", 48, 100);
                    ReminderEditTaskDialogFragment.this.task.setDate(ReminderEditTaskDialogFragment.this.calendar.getTimeInMillis());
                    Notif_loader.setOneNotification(ReminderEditTaskDialogFragment.this.getActivity(), ReminderEditTaskDialogFragment.this.task);
                } else {
                    new VaiToast(ReminderEditTaskDialogFragment.this.getActivity(), "Не указано время!");
                }
                if (ReminderEditTaskDialogFragment.this.task.getRepeatMode() == 1 && ReminderEditTaskDialogFragment.this.task.getIntDaysWeek() == 0) {
                    new VaiToast(ReminderEditTaskDialogFragment.this.getActivity(), "Вы не указали - Дни недели");
                }
                ReminderEditTaskDialogFragment.this.task.setTitle(editText.getText().toString());
                ReminderEditTaskDialogFragment.this.task.setStatus(1);
                ReminderEditTaskDialogFragment.this.editingTaskListener.onTaskEdited(ReminderEditTaskDialogFragment.this.task);
                dialogInterface.dismiss();
            }
        });
        builder.setNegativeButton(R.string.dialog_cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i8) {
                dialogInterface.cancel();
            }
        });
        AlertDialog create = builder.create();
        create.setOnShowListener(new DialogInterface.OnShowListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.5
            @Override // android.content.DialogInterface.OnShowListener
            public void onShow(DialogInterface dialogInterface) {
                final Button button = ((AlertDialog) dialogInterface).getButton(-1);
                if (editText.length() == 0) {
                    button.setEnabled(false);
                    textInputLayout.setError(ReminderEditTaskDialogFragment.this.getResources().getString(R.string.dialog_error_empty_title));
                }
                editText.addTextChangedListener(new TextWatcher() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.5.1
                    @Override // android.text.TextWatcher
                    public void afterTextChanged(Editable editable) {
                    }

                    @Override // android.text.TextWatcher
                    public void beforeTextChanged(CharSequence charSequence, int i8, int i9, int i10) {
                    }

                    @Override // android.text.TextWatcher
                    public void onTextChanged(CharSequence charSequence, int i8, int i9, int i10) {
                        if (charSequence.length() == 0) {
                            button.setEnabled(false);
                            textInputLayout.setError(ReminderEditTaskDialogFragment.this.getResources().getString(R.string.dialog_error_empty_title));
                        } else {
                            button.setEnabled(true);
                            textInputLayout.setErrorEnabled(false);
                        }
                    }
                });
            }
        });
        return create;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDialogSelect_Time() {
        if (this.etTime.length() == 0) {
            this.etTime.setText(UtilsTime.PROBEL);
        }
        DialogTimePicker dialogTimePicker = new DialogTimePicker();
        dialogTimePicker.setTargetFragment(this, 2);
        dialogTimePicker.show(getFragmentManager(), "TimePickerFragment");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDialogSelect_Data() {
        if (this.etDate.length() == 0) {
            this.etDate.setText(UtilsTime.PROBEL);
        }
        DialogDatePicker dialogDatePicker = new DialogDatePicker();
        dialogDatePicker.setTargetFragment(this, 1);
        dialogDatePicker.show(getFragmentManager(), "DatePickerFragment");
    }

    private void firstValuesUI() {
        this.tvHijra.setText("");
        if (this.task.getRepeatMode() == 1) {
            setWeekText();
        }
        if (this.task.getRepeatMode() != 2) {
            this.tilDate.setVisibility(4);
        } else {
            this.tilDate.setVisibility(0);
        }
        if (this.task.getDate() != 0) {
            if (this.task.getRepeatMode() == 2) {
                this.tvHijra.setText(UtilsTime.getDateHijraDMY(this.task.getDate(), UtilsTime.PROBEL));
                this.etDate.setText(UtilsTime.getDate(this.task.getDate()));
            }
            this.etTime.setText(UtilsTime.getTime(this.task.getDate()));
        }
    }

    private void uiSpinnerColor(View view) {
        Spinner spinner = (Spinner) view.findViewById(R.id.spDialogTaskColor);
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_dropdown_item, ModelTask.COLOR_BOX));
        spinner.setSelection(this.task.getPriority());
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.6
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view2, int i, long j) {
                ReminderEditTaskDialogFragment.this.task.setPriority(i);
            }
        });
    }

    private void setNewPreferenceValue(boolean z, int i) {
        this.task.setPreferences(Notif_loader.modifyBit(this.task.getPreferences(), i, z ? 1 : 0));
    }

    private void uiOtherPreferences(View view) {
        Log.d(Log.MY_LOGS, " Настройки из базы " + this.task.getPreferences());
        Switch r0 = (Switch) view.findViewById(R.id.swVibration);
        r0.setChecked(Notif_loader.getBitInPos(this.task.getPreferences(), 7));
        r0.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.-$$Lambda$ReminderEditTaskDialogFragment$5eT7yS3pCUmkPc9pux4vSjIf0bU
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                ReminderEditTaskDialogFragment.this.lambda$uiOtherPreferences$0$ReminderEditTaskDialogFragment(compoundButton, z);
            }
        });
        Switch r02 = (Switch) view.findViewById(R.id.swLights);
        r02.setChecked(Notif_loader.getBitInPos(this.task.getPreferences(), 8));
        r02.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.-$$Lambda$ReminderEditTaskDialogFragment$9q3uOi5ba1nShfbpl_L_RQyhMko
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                ReminderEditTaskDialogFragment.this.lambda$uiOtherPreferences$1$ReminderEditTaskDialogFragment(compoundButton, z);
            }
        });
        Spinner spinner = (Spinner) view.findViewById(R.id.spDialogTaskImportance);
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_dropdown_item, ModelTask.IMPORTANCE_LEVELS));
        spinner.setSelection(Notif_loader.getTrueBitPosInRange(this.task.getPreferences(), 0, 5));
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.7
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view2, int i, long j) {
                ReminderEditTaskDialogFragment.this.task.setPreferences(Notif_loader.setTrueInDigit((ReminderEditTaskDialogFragment.this.task.getPreferences() >> 6) << 6, i));
            }
        });
    }

    public /* synthetic */ void lambda$uiOtherPreferences$0$ReminderEditTaskDialogFragment(CompoundButton compoundButton, boolean z) {
        setNewPreferenceValue(z, 7);
    }

    public /* synthetic */ void lambda$uiOtherPreferences$1$ReminderEditTaskDialogFragment(CompoundButton compoundButton, boolean z) {
        setNewPreferenceValue(z, 8);
    }

    private void uiSpinnerRepeat(View view) {
        Spinner spinner = (Spinner) view.findViewById(R.id.spDialogRepeat);
        this.tvHijra = (TextView) view.findViewById(R.id.tvHijra);
        this.tvHijra.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (ReminderEditTaskDialogFragment.this.task.getRepeatMode() == 1) {
                    ReminderEditTaskDialogFragment.this.showDialogSelectDaysInWeek();
                }
            }
        });
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_dropdown_item, ModelTask.REPEAT_MODE));
        spinner.setSelection(this.task.getRepeatMode());
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.9
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view2, int i, long j) {
                if (!ReminderEditTaskDialogFragment.this.isFirstSpinners_Initialization) {
                    Log.d(Log.MY_LOGS, " TRUE " + i);
                    ReminderEditTaskDialogFragment.this.setRepeatValues(i);
                }
                Log.d(Log.MY_LOGS, " POS " + i);
                ReminderEditTaskDialogFragment.this.isFirstSpinners_Initialization = false;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setRepeatValues(int i) {
        this.tilDate.setVisibility(4);
        if (i == 0) {
            dateOff();
            weekOff();
        }
        if (i == 1) {
            dateOff();
            setWeekText();
            showDialogSelectDaysInWeek();
        }
        if (i == 2) {
            showDialogSelect_Data();
            weekOff();
            this.tilDate.setVisibility(0);
            if (this.task.getDate() != 0) {
                this.etDate.setText(UtilsTime.getDate(this.task.getDate()));
                this.etTime.setText(UtilsTime.getTime(this.task.getDate()));
                this.tvHijra.setText(UtilsTime.getDateHijraDMY(this.task.getDate(), UtilsTime.PROBEL));
            }
        }
        this.task.setRepeatMode(i);
    }

    private void setWeekText() {
        this.tvHijra.setText(Html.fromHtml("<b>Выбрать Дни</b>"));
    }

    private void uiSpinnerType(View view) {
        final RelativeLayout relativeLayout = (RelativeLayout) view.findViewById(R.id.rlMorePrefer);
        ((TextView) view.findViewById(R.id.tvMorePref)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (relativeLayout.getVisibility() == 8) {
                    relativeLayout.setVisibility(0);
                } else {
                    relativeLayout.setVisibility(8);
                }
            }
        });
        ((TextView) view.findViewById(R.id.tvLink)).setText("ссылка");
        Spinner spinner = (Spinner) view.findViewById(R.id.spDialogTypeReminder);
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_dropdown_item, ModelTask.REMINDER_TYPS));
        spinner.setSelection(this.task.getType());
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.11
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view2, int i, long j) {
                ReminderEditTaskDialogFragment.this.task.setType(i);
                ReminderEditTaskDialogFragment.this.task.setLink(null);
            }
        });
    }

    private void dateOff() {
        this.tvHijra.setText("");
        this.etTime.setText("");
        this.etDate.setText("");
        this.task.setDate(0L);
    }

    private void weekOff() {
        this.tvHijra.setText("");
        this.task.setIntDaysWeek(0);
        this.task.setBuffWeekDay(0);
    }

    public void showDialogSelectDaysInWeek() {
        final boolean[] boolArrWeekDays = this.task.getBoolArrWeekDays();
        Log.d(Log.MY_LOGS, this.task.getIntDaysWeek() + " Перед открытием недели которые загрузили " + Arrays.toString(boolArrWeekDays));
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle("Выберите дни");
        View inflate = getLayoutInflater().inflate(R.layout.dialog_select_day_of_week, (ViewGroup) null);
        CompoundButton.OnCheckedChangeListener onCheckedChangeListener = new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.12
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                switch (compoundButton.getId()) {
                    case R.id.cb1 /* 2131296391 */:
                        boolArrWeekDays[1] = z;
                        break;
                    case R.id.cb2 /* 2131296392 */:
                        boolArrWeekDays[2] = z;
                        break;
                    case R.id.cb3 /* 2131296393 */:
                        boolArrWeekDays[3] = z;
                        break;
                    case R.id.cb4 /* 2131296394 */:
                        boolArrWeekDays[4] = z;
                        break;
                    case R.id.cb5 /* 2131296395 */:
                        boolArrWeekDays[5] = z;
                        break;
                    case R.id.cb6 /* 2131296396 */:
                        boolArrWeekDays[6] = z;
                        break;
                    case R.id.cb7 /* 2131296397 */:
                        boolArrWeekDays[0] = z;
                        break;
                }
            }
        };
        CheckBox checkBox = (CheckBox) inflate.findViewById(R.id.cb1);
        checkBox.setChecked(boolArrWeekDays[1]);
        checkBox.setOnCheckedChangeListener(onCheckedChangeListener);
        CheckBox checkBox2 = (CheckBox) inflate.findViewById(R.id.cb2);
        checkBox2.setChecked(boolArrWeekDays[2]);
        checkBox2.setOnCheckedChangeListener(onCheckedChangeListener);
        CheckBox checkBox3 = (CheckBox) inflate.findViewById(R.id.cb3);
        checkBox3.setChecked(boolArrWeekDays[3]);
        checkBox3.setOnCheckedChangeListener(onCheckedChangeListener);
        CheckBox checkBox4 = (CheckBox) inflate.findViewById(R.id.cb4);
        checkBox4.setChecked(boolArrWeekDays[4]);
        checkBox4.setOnCheckedChangeListener(onCheckedChangeListener);
        CheckBox checkBox5 = (CheckBox) inflate.findViewById(R.id.cb5);
        checkBox5.setChecked(boolArrWeekDays[5]);
        checkBox5.setOnCheckedChangeListener(onCheckedChangeListener);
        CheckBox checkBox6 = (CheckBox) inflate.findViewById(R.id.cb6);
        checkBox6.setChecked(boolArrWeekDays[6]);
        checkBox6.setOnCheckedChangeListener(onCheckedChangeListener);
        CheckBox checkBox7 = (CheckBox) inflate.findViewById(R.id.cb7);
        checkBox7.setChecked(boolArrWeekDays[0]);
        checkBox7.setOnCheckedChangeListener(onCheckedChangeListener);
        builder.setView(inflate);
        builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.13
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                ReminderEditTaskDialogFragment.this.task.convert_setWeekBoolArrToInt(boolArrWeekDays);
                if (ReminderEditTaskDialogFragment.this.task.getIntDaysWeek() != 0) {
                    Log.d(Log.MY_LOGS, ReminderEditTaskDialogFragment.this.task.getIntDaysWeek() + " Дни недели которые отметили " + Arrays.toString(ReminderEditTaskDialogFragment.this.task.getBoolArrWeekDays()));
                    dialogInterface.dismiss();
                    return;
                }
                new VaiToast(ReminderEditTaskDialogFragment.this.getActivity(), "Выберите дни недели");
            }
        });
        builder.setNegativeButton(R.string.dialog_cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.14
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
            }
        });
        builder.create();
        builder.show();
        Log.d(Log.MY_LOGS, this.task.getIntDaysWeek() + " После открыти " + Arrays.toString(boolArrWeekDays));
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        if (i != 1) {
            if (i == 2 && i2 == -1) {
                int intExtra = intent.getIntExtra(DialogTimePicker.TAG_HOUR_SELECTED, -1);
                int intExtra2 = intent.getIntExtra(DialogTimePicker.TAG_MINUTE_SELECTED, -1);
                this.calendar.set(11, intExtra);
                this.calendar.set(12, intExtra2);
                this.calendar.set(13, 0);
                this.etTime.setText(UtilsTime.getTime(this.calendar.getTimeInMillis()));
                this.task.setDate(this.calendar.getTimeInMillis());
                return;
            }
            return;
        }
        if (i2 == -1) {
            int intExtra3 = intent.getIntExtra(DialogDatePicker.TAG_YEAR_SELECTED, -1);
            int intExtra4 = intent.getIntExtra(DialogDatePicker.TAG_MONTH_SELECTED, -1);
            int intExtra5 = intent.getIntExtra(DialogDatePicker.TAG_DAY_SELECTED, -1);
            this.calendar.set(1, intExtra3);
            this.calendar.set(2, intExtra4);
            this.calendar.set(5, intExtra5);
            this.etDate.setText(UtilsTime.getDate(this.calendar.getTimeInMillis()));
            this.tvHijra.setText(UtilsTime.getDateHijraDMY(intExtra3, intExtra4, intExtra5));
            this.task.setDate(this.calendar.getTimeInMillis());
        }
    }
}
