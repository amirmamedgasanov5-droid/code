package ing.galgaev.quran.dialog;

import android.app.AlertDialog;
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
import ing.galgaev.quran.Notif.Notif_loader;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.ReminderAdd_One_Activity;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.objects.ModelTask;
import ing.galgaev.quran.saview.VaiToast;
import java.util.Arrays;
import java.util.Calendar;

/* loaded from: classes.dex */
public class ReminderAddingTaskDialogFragment extends DialogFragment {
    public static final int DIALOG_FRAGMENT_DATA = 1;
    public static final int DIALOG_FRAGMENT_TIME = 2;
    public static final String KEY_LINK = "link";
    public static final String KEY_TITLE = "title";
    public static final String TYPE_KEY = "reminder_format";
    private AddingTaskListener addingTaskListener;
    private Calendar calendar;
    EditText etDate;
    EditText etTime;
    private boolean isFirstSpinners_Initialization;
    int mStackLevel = 0;
    ModelTask task;
    private TextInputLayout tilDate;
    private TextView tvHijra;

    public interface AddingTaskListener {
        void onTaskAdded(ModelTask modelTask);

        void onTaskAddingCancel();
    }

    public static ReminderAddingTaskDialogFragment newInstance(CharSequence charSequence, int i, String str) {
        Bundle bundle = new Bundle();
        bundle.putCharSequence("title", charSequence);
        bundle.putInt(TYPE_KEY, i);
        bundle.putString("link", str);
        ReminderAddingTaskDialogFragment reminderAddingTaskDialogFragment = new ReminderAddingTaskDialogFragment();
        reminderAddingTaskDialogFragment.setArguments(bundle);
        return reminderAddingTaskDialogFragment;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("level", this.mStackLevel);
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        String str;
        String str2;
        this.addingTaskListener = (AddingTaskListener) getActivity();
        if (bundle != null) {
            this.mStackLevel = bundle.getInt("level");
        }
        Bundle arguments = getArguments();
        int i = 0;
        if (arguments != null) {
            i = arguments.getInt(TYPE_KEY);
            str2 = arguments.getString("title");
            str = arguments.getString("link");
        } else {
            str = null;
            str2 = null;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle(R.string.dialog_title);
        View inflate = getActivity().getLayoutInflater().inflate(R.layout.dialog_add_reminder, (ViewGroup) null);
        final TextInputLayout textInputLayout = (TextInputLayout) inflate.findViewById(R.id.tilDialogTaskTitle);
        final EditText editText = textInputLayout.getEditText();
        editText.setText(str2);
        this.tilDate = (TextInputLayout) inflate.findViewById(R.id.tilDialogTaskDate);
        this.etDate = this.tilDate.getEditText();
        this.tilDate.setVisibility(4);
        final TextInputLayout textInputLayout2 = (TextInputLayout) inflate.findViewById(R.id.tilDialogTaskTime);
        this.etTime = textInputLayout2.getEditText();
        textInputLayout.setHint(getResources().getString(R.string.task_title));
        this.tilDate.setHint(getResources().getString(R.string.task_date));
        textInputLayout2.setHint(getResources().getString(R.string.task_time));
        builder.setView(inflate);
        this.task = new ModelTask();
        this.task.setTitle(str2);
        this.task.setType(i);
        this.task.setLink(str);
        this.task.setPreferences(400);
        this.calendar = Calendar.getInstance();
        this.isFirstSpinners_Initialization = true;
        uiSpinnerRepeat(inflate);
        uiSpinnerType(inflate);
        uiSpinnerColor(inflate);
        uiOtherPreferences(inflate);
        firstValuesUI();
        this.etDate.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.-$$Lambda$ReminderAddingTaskDialogFragment$bdyFYZMBlCEdF00_PS57PRNa8Ww
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ReminderAddingTaskDialogFragment.this.lambda$onCreateDialog$0$ReminderAddingTaskDialogFragment(view);
            }
        });
        this.etTime.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ReminderAddingTaskDialogFragment.this.showDialogSelect_Time();
            }
        });
        builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                if (ReminderAddingTaskDialogFragment.this.task.getDate() != 0) {
                    new VaiToast(ReminderAddingTaskDialogFragment.this.getActivity(), "Напоминание добавлено", 48, 100);
                    ReminderAddingTaskDialogFragment.this.task.setDate(ReminderAddingTaskDialogFragment.this.calendar.getTimeInMillis());
                    Notif_loader.setOneNotification(ReminderAddingTaskDialogFragment.this.getActivity(), ReminderAddingTaskDialogFragment.this.task);
                } else {
                    new VaiToast(ReminderAddingTaskDialogFragment.this.getActivity(), "Не указано время!");
                }
                if (ReminderAddingTaskDialogFragment.this.task.getRepeatMode() == 1 && ReminderAddingTaskDialogFragment.this.task.getIntDaysWeek() == 0) {
                    new VaiToast(ReminderAddingTaskDialogFragment.this.getActivity(), "Вы не указали - Дни недели");
                }
                ReminderAddingTaskDialogFragment.this.task.setTitle(editText.getText().toString());
                ReminderAddingTaskDialogFragment.this.task.setStatus(1);
                ReminderAddingTaskDialogFragment.this.addingTaskListener.onTaskAdded(ReminderAddingTaskDialogFragment.this.task);
                dialogInterface.dismiss();
            }
        });
        builder.setNegativeButton(R.string.dialog_cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.-$$Lambda$ReminderAddingTaskDialogFragment$-I9-PekcreVMG7DUKrDrbeduL-w
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                ReminderAddingTaskDialogFragment.this.lambda$onCreateDialog$1$ReminderAddingTaskDialogFragment(dialogInterface, i2);
            }
        });
        AlertDialog create = builder.create();
        create.setOnShowListener(new DialogInterface.OnShowListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.3
            @Override // android.content.DialogInterface.OnShowListener
            public void onShow(DialogInterface dialogInterface) {
                final Button button = ((AlertDialog) dialogInterface).getButton(-1);
                if (editText.length() == 0) {
                    button.setEnabled(false);
                    textInputLayout.setError(ReminderAddingTaskDialogFragment.this.getResources().getString(R.string.dialog_error_empty_title));
                }
                if (ReminderAddingTaskDialogFragment.this.etTime.length() == 0) {
                    button.setEnabled(false);
                    textInputLayout2.setError(ReminderAddingTaskDialogFragment.this.getResources().getString(R.string.dialog_error_empty_time));
                }
                ReminderAddingTaskDialogFragment.this.etTime.addTextChangedListener(new TextWatcher() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.3.1
                    @Override // android.text.TextWatcher
                    public void afterTextChanged(Editable editable) {
                    }

                    @Override // android.text.TextWatcher
                    public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                    }

                    @Override // android.text.TextWatcher
                    public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                        if (charSequence.length() == 0) {
                            button.setEnabled(false);
                            textInputLayout2.setError(ReminderAddingTaskDialogFragment.this.getResources().getString(R.string.dialog_error_empty_time));
                        } else {
                            button.setEnabled(true);
                            textInputLayout2.setErrorEnabled(false);
                        }
                    }
                });
                editText.addTextChangedListener(new TextWatcher() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.3.2
                    @Override // android.text.TextWatcher
                    public void afterTextChanged(Editable editable) {
                    }

                    @Override // android.text.TextWatcher
                    public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                    }

                    @Override // android.text.TextWatcher
                    public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                        if (charSequence.length() == 0) {
                            button.setEnabled(false);
                            textInputLayout.setError(ReminderAddingTaskDialogFragment.this.getResources().getString(R.string.dialog_error_empty_title));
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

    public /* synthetic */ void lambda$onCreateDialog$0$ReminderAddingTaskDialogFragment(View view) {
        showDialogSelect_Data();
    }

    public /* synthetic */ void lambda$onCreateDialog$1$ReminderAddingTaskDialogFragment(DialogInterface dialogInterface, int i) {
        dialogInterface.cancel();
        ((AddingTaskListener) getActivity()).onTaskAddingCancel();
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

    private void showDialogSelect_Data() {
        if (this.etDate.length() == 0) {
            this.etDate.setText(UtilsTime.PROBEL);
        }
        DialogDatePicker dialogDatePicker = new DialogDatePicker();
        dialogDatePicker.setTargetFragment(this, 1);
        dialogDatePicker.show(getFragmentManager(), "DatePickerFragment");
    }

    private void firstValuesUI() {
        this.tvHijra.setText("");
    }

    private void uiSpinnerColor(View view) {
        Spinner spinner = (Spinner) view.findViewById(R.id.spDialogTaskColor);
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_dropdown_item, ModelTask.COLOR_BOX));
        spinner.setSelection(this.task.getPriority());
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.4
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view2, int i, long j) {
                ReminderAddingTaskDialogFragment.this.task.setPriority(i);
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
        r0.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.-$$Lambda$ReminderAddingTaskDialogFragment$K8ddVUXSdZU9txANEKI6xxP5Qpo
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                ReminderAddingTaskDialogFragment.this.lambda$uiOtherPreferences$2$ReminderAddingTaskDialogFragment(compoundButton, z);
            }
        });
        Switch r02 = (Switch) view.findViewById(R.id.swLights);
        r02.setChecked(Notif_loader.getBitInPos(this.task.getPreferences(), 8));
        r02.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.-$$Lambda$ReminderAddingTaskDialogFragment$8FTHT21Ur9SPNNd5WkmxbgRCTRE
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                ReminderAddingTaskDialogFragment.this.lambda$uiOtherPreferences$3$ReminderAddingTaskDialogFragment(compoundButton, z);
            }
        });
        Spinner spinner = (Spinner) view.findViewById(R.id.spDialogTaskImportance);
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_dropdown_item, ModelTask.IMPORTANCE_LEVELS));
        spinner.setSelection(Notif_loader.getTrueBitPosInRange(this.task.getPreferences(), 0, 5));
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.5
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view2, int i, long j) {
                ReminderAddingTaskDialogFragment.this.task.setPreferences(Notif_loader.setTrueInDigit((ReminderAddingTaskDialogFragment.this.task.getPreferences() >> 6) << 6, i));
            }
        });
    }

    public /* synthetic */ void lambda$uiOtherPreferences$2$ReminderAddingTaskDialogFragment(CompoundButton compoundButton, boolean z) {
        setNewPreferenceValue(z, 7);
    }

    public /* synthetic */ void lambda$uiOtherPreferences$3$ReminderAddingTaskDialogFragment(CompoundButton compoundButton, boolean z) {
        setNewPreferenceValue(z, 8);
    }

    private void uiSpinnerRepeat(View view) {
        Spinner spinner = (Spinner) view.findViewById(R.id.spDialogRepeat);
        this.tvHijra = (TextView) view.findViewById(R.id.tvHijra);
        this.tvHijra.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (ReminderAddingTaskDialogFragment.this.task.getRepeatMode() == 1) {
                    ReminderAddingTaskDialogFragment.this.showDialogSelectDaysInWeek();
                }
            }
        });
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_dropdown_item, ModelTask.REPEAT_MODE));
        spinner.setSelection(this.task.getRepeatMode());
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.7
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view2, int i, long j) {
                if (!ReminderAddingTaskDialogFragment.this.isFirstSpinners_Initialization) {
                    Log.d(Log.MY_LOGS, " TRUE " + i);
                    ReminderAddingTaskDialogFragment.this.setRepeatValues(i);
                }
                Log.d(Log.MY_LOGS, " POS " + i);
                ReminderAddingTaskDialogFragment.this.isFirstSpinners_Initialization = false;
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
        ((TextView) view.findViewById(R.id.tvMorePref)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.8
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
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.9
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view2, int i, long j) {
                ReminderAddingTaskDialogFragment.this.task.setType(i);
                ReminderAddingTaskDialogFragment.this.task.setLink(null);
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
        CompoundButton.OnCheckedChangeListener onCheckedChangeListener = new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.10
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
        builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.11
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                ReminderAddingTaskDialogFragment.this.task.convert_setWeekBoolArrToInt(boolArrWeekDays);
                if (ReminderAddingTaskDialogFragment.this.task.getIntDaysWeek() != 0) {
                    Log.d(Log.MY_LOGS, ReminderAddingTaskDialogFragment.this.task.getIntDaysWeek() + " Дни недели которые отметили " + Arrays.toString(ReminderAddingTaskDialogFragment.this.task.getBoolArrWeekDays()));
                    dialogInterface.dismiss();
                    return;
                }
                new VaiToast(ReminderAddingTaskDialogFragment.this.getActivity(), "Выберите дни недели");
            }
        });
        builder.setNegativeButton(R.string.dialog_cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.12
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

    @Override // androidx.fragment.app.DialogFragment
    public void dismiss() {
        super.dismiss();
        Log.d(Log.MY_LOGS, "ReminderAddingTaskDialogFragment dismiss()");
    }

    @Override // androidx.fragment.app.DialogFragment
    public void dismissAllowingStateLoss() {
        super.dismissAllowingStateLoss();
        Log.d(Log.MY_LOGS, "ReminderAddingTaskDialogFragment dismissAllowingStateLoss()");
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDetach() {
        super.onDetach();
        if (getActivity() instanceof ReminderAdd_One_Activity) {
            getActivity().finish();
        }
        Log.d(Log.MY_LOGS, "ReminderAddingTaskDialogFragment onDetach()");
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        Log.d(Log.MY_LOGS, "ReminderAddingTaskDialogFragment onStart()");
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        Log.d(Log.MY_LOGS, "ReminderAddingTaskDialogFragment onStop()");
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        Log.d(Log.MY_LOGS, "ReminderAddingTaskDialogFragment onDestroyView()");
    }
}
