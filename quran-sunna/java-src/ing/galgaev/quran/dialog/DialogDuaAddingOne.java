package ing.galgaev.quran.dialog;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.Html;
import android.text.Spanned;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import androidx.fragment.app.DialogFragment;
import com.google.android.material.textfield.TextInputLayout;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.database.DB_Dua_Add;
import ing.galgaev.quran.objects.ModelDua;
import java.util.Calendar;

/* loaded from: classes.dex */
public class DialogDuaAddingOne extends DialogFragment {
    private static String ADDING_NEW_DUA = "isNew";
    private String arabic;
    private Calendar calendar;
    private int color;
    private String comment;
    private long date;
    AddingDuaListener duaListener;
    EditText etAr;
    EditText etCmt;
    EditText etRu;
    EditText etTri;
    private boolean isNewDua;
    int mStackLevel = 0;
    private String perevod;
    private int status;
    private long timeStamp;
    private String title;
    private String trans;

    public interface AddingDuaListener {
        void onDuaAdded(ModelDua modelDua);

        void onDuaAddingCancel();

        void onDuaEdited(ModelDua modelDua);
    }

    public static DialogDuaAddingOne newInstance(ModelDua modelDua) {
        Bundle bundle = new Bundle();
        bundle.putBoolean(ADDING_NEW_DUA, true);
        if (modelDua != null) {
            bundle.putBoolean(ADDING_NEW_DUA, false);
            bundle.putString("title", modelDua.getTitle());
            bundle.putString(DB_Dua_Add.DUA_COL_ARABIC, modelDua.getArabic());
            bundle.putString(DB_Dua_Add.DUA_COL_PERVOD, modelDua.getPerevod());
            bundle.putString(DB_Dua_Add.DUA_COL_TRANSLITERATION, modelDua.getTransliteration());
            bundle.putString("comment", modelDua.getComment());
            bundle.putInt("color", modelDua.getPriority());
            bundle.putLong(DB_Dua_Add.DUA_COL_DATE, modelDua.getDate());
            bundle.putLong(DB_Dua_Add.DUA_TIME_STAMP_COLUMN, modelDua.getTimeStamp());
        }
        DialogDuaAddingOne dialogDuaAddingOne = new DialogDuaAddingOne();
        dialogDuaAddingOne.setArguments(bundle);
        return dialogDuaAddingOne;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.isNewDua = getArguments().getBoolean(ADDING_NEW_DUA, true);
        if (this.isNewDua) {
            return;
        }
        this.title = getArguments().getString("title");
        this.arabic = getArguments().getString(DB_Dua_Add.DUA_COL_ARABIC);
        this.perevod = getArguments().getString(DB_Dua_Add.DUA_COL_PERVOD);
        this.trans = getArguments().getString(DB_Dua_Add.DUA_COL_TRANSLITERATION);
        this.comment = getArguments().getString("comment");
        this.color = getArguments().getInt("color");
        this.date = getArguments().getLong(DB_Dua_Add.DUA_COL_DATE);
        this.status = getArguments().getInt(DB_Dua_Add.DUA_COL_STATUS);
        this.timeStamp = getArguments().getLong(DB_Dua_Add.DUA_TIME_STAMP_COLUMN);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("level", this.mStackLevel);
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        TextInputLayout textInputLayout;
        final ModelDua modelDua;
        if (bundle != null) {
            this.mStackLevel = bundle.getInt("level");
        }
        this.duaListener = (AddingDuaListener) getActivity();
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        if (this.isNewDua) {
            builder.setTitle(R.string.menu_item_add_dua);
        } else {
            builder.setTitle(R.string.menu_item_update_dua);
        }
        View inflate = getActivity().getLayoutInflater().inflate(R.layout.dialog_add_dua, (ViewGroup) null);
        TextInputLayout textInputLayout2 = (TextInputLayout) inflate.findViewById(R.id.tilDialogTaskTitle);
        final EditText editText = textInputLayout2.getEditText();
        TextInputLayout textInputLayout3 = (TextInputLayout) inflate.findViewById(R.id.tilDialogDuaArabic);
        this.etAr = textInputLayout3.getEditText();
        TextInputLayout textInputLayout4 = (TextInputLayout) inflate.findViewById(R.id.tilDialogDuaTranslate);
        this.etRu = textInputLayout4.getEditText();
        TextInputLayout textInputLayout5 = (TextInputLayout) inflate.findViewById(R.id.tilDialogDuaTransliteration);
        this.etTri = textInputLayout5.getEditText();
        TextInputLayout textInputLayout6 = (TextInputLayout) inflate.findViewById(R.id.tilDialogDuaComment);
        this.etCmt = textInputLayout6.getEditText();
        Spinner spinner = (Spinner) inflate.findViewById(R.id.spDialogTaskPriority);
        textInputLayout2.setHint(getResources().getString(R.string.add_dua_title));
        textInputLayout3.setHint(getResources().getString(R.string.add_dua_arabic));
        textInputLayout4.setHint(getResources().getString(R.string.add_dua_translate));
        textInputLayout5.setHint(getResources().getString(R.string.add_dua_transliteration));
        textInputLayout6.setHint(getResources().getString(R.string.add_dua_comment));
        builder.setView(inflate);
        if (!this.isNewDua) {
            textInputLayout = textInputLayout2;
            modelDua = new ModelDua(this.title, this.arabic, this.perevod, this.trans, this.comment, this.date, this.color, this.status, this.timeStamp);
            editText = editText;
            editText.setText(this.title);
            this.etAr.setText(this.arabic);
            this.etRu.setText(this.perevod);
            this.etTri.setText(this.trans);
            this.etCmt.setText(this.comment);
        } else {
            textInputLayout = textInputLayout2;
            modelDua = new ModelDua();
        }
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_dropdown_item, ModelDua.PRIORITY_LEVELS));
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.1
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                modelDua.setPriority(i);
            }
        });
        this.calendar = Calendar.getInstance();
        Calendar calendar = this.calendar;
        calendar.set(11, calendar.get(12));
        this.etAr.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (DialogDuaAddingOne.this.etAr.length() == 0) {
                    DialogDuaAddingOne.this.etAr.setText(UtilsTime.PROBEL);
                }
                DialogDuaAddingOne dialogDuaAddingOne = DialogDuaAddingOne.this;
                dialogDuaAddingOne.showTextInputDialog(1, dialogDuaAddingOne.etAr.getText().toString());
            }
        });
        this.etRu.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (DialogDuaAddingOne.this.etRu.length() == 0) {
                    DialogDuaAddingOne.this.etRu.setText(UtilsTime.PROBEL);
                }
                DialogDuaAddingOne dialogDuaAddingOne = DialogDuaAddingOne.this;
                dialogDuaAddingOne.showTextInputDialog(2, dialogDuaAddingOne.etRu.getText().toString());
            }
        });
        this.etTri.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (DialogDuaAddingOne.this.etTri.length() == 0) {
                    DialogDuaAddingOne.this.etTri.setText(UtilsTime.PROBEL);
                }
                DialogDuaAddingOne dialogDuaAddingOne = DialogDuaAddingOne.this;
                dialogDuaAddingOne.showTextInputDialog(3, dialogDuaAddingOne.etTri.getText().toString());
            }
        });
        this.etCmt.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (DialogDuaAddingOne.this.etCmt.length() == 0) {
                    DialogDuaAddingOne.this.etCmt.setText(UtilsTime.PROBEL);
                }
                DialogDuaAddingOne dialogDuaAddingOne = DialogDuaAddingOne.this;
                dialogDuaAddingOne.showTextInputDialog(4, dialogDuaAddingOne.etCmt.getText().toString());
            }
        });
        builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.6
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                modelDua.setTitle(editText.getText().toString());
                modelDua.setArabic(DialogDuaAddingOne.this.etAr.getText().toString());
                modelDua.setPerevod(DialogDuaAddingOne.this.etRu.getText().toString());
                modelDua.setTransliteration(DialogDuaAddingOne.this.etTri.getText().toString());
                modelDua.setComment(DialogDuaAddingOne.this.etCmt.getText().toString());
                modelDua.setStatus(1);
                if (DialogDuaAddingOne.this.etAr.length() != 0 || DialogDuaAddingOne.this.etRu.length() != 0) {
                    modelDua.setDate(DialogDuaAddingOne.this.calendar.getTimeInMillis());
                }
                if (DialogDuaAddingOne.this.isNewDua) {
                    DialogDuaAddingOne.this.duaListener.onDuaAdded(modelDua);
                } else {
                    DialogDuaAddingOne.this.duaListener.onDuaEdited(modelDua);
                }
                DialogDuaAddingOne.this.dismiss();
            }
        });
        builder.setNegativeButton(R.string.dialog_cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.7
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                ((AddingDuaListener) DialogDuaAddingOne.this.getActivity()).onDuaAddingCancel();
                dialogInterface.cancel();
            }
        });
        AlertDialog create = builder.create();
        final TextInputLayout textInputLayout7 = textInputLayout;
        create.setOnShowListener(new DialogInterface.OnShowListener() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.8
            @Override // android.content.DialogInterface.OnShowListener
            public void onShow(DialogInterface dialogInterface) {
                final Button button = ((AlertDialog) dialogInterface).getButton(-1);
                if (editText.length() == 0) {
                    button.setEnabled(false);
                    textInputLayout7.setError(DialogDuaAddingOne.this.getResources().getString(R.string.dialog_error_empty_title));
                }
                editText.addTextChangedListener(new TextWatcher() { // from class: ing.galgaev.quran.dialog.DialogDuaAddingOne.8.1
                    @Override // android.text.TextWatcher
                    public void afterTextChanged(Editable editable) {
                    }

                    @Override // android.text.TextWatcher
                    public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                    }

                    @Override // android.text.TextWatcher
                    public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                        if (charSequence.length() == 0) {
                            button.setEnabled(false);
                            textInputLayout7.setError(DialogDuaAddingOne.this.getResources().getString(R.string.dialog_error_empty_title));
                        } else {
                            button.setEnabled(true);
                            textInputLayout7.setErrorEnabled(false);
                        }
                    }
                });
            }
        });
        return create;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showTextInputDialog(int i, String str) {
        DialogDuaEditTextPart newInstance = DialogDuaEditTextPart.newInstance(i, str);
        newInstance.setTargetFragment(this, i);
        newInstance.show(getFragmentManager(), "DialogDuaEditTextPart");
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        String stringExtra = intent.getStringExtra(DialogDuaEditTextPart.TXT_CONT_KEY);
        if (i2 == -1) {
            setTextToEtView(i, stringExtra);
        }
    }

    private void setTextToEtView(int i, String str) {
        if (i == 1) {
            this.etAr.setText(fromHtml(str));
            return;
        }
        if (i == 2) {
            this.etRu.setText(fromHtml(str));
        } else if (i == 3) {
            this.etTri.setText(fromHtml(str));
        } else {
            if (i != 4) {
                return;
            }
            this.etCmt.setText(fromHtml(str));
        }
    }

    public static Spanned fromHtml(String str) {
        if (Build.VERSION.SDK_INT >= 24) {
            return Html.fromHtml(str, 0);
        }
        return Html.fromHtml(str);
    }
}
