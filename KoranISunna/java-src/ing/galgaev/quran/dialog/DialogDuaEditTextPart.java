package ing.galgaev.quran.dialog;

import android.content.Intent;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import androidx.fragment.app.DialogFragment;
import com.google.android.material.textfield.TextInputLayout;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class DialogDuaEditTextPart extends DialogFragment implements View.OnClickListener {
    public static final int DIALOG_ARABIC = 1;
    public static final int DIALOG_COMMENT = 4;
    public static final int DIALOG_PEREVOD = 2;
    public static final int DIALOG_TRANSLITER = 3;
    public static final String TXT_CONT_KEY = "txt_cont";
    public static final String TXT_VER_KEY = "txtver";
    EditText etText;
    private KoranResInst resInst;
    private String textCont;
    private int textVer;
    private int nSura = 1;
    private int nAya = -1;

    static DialogDuaEditTextPart newInstance(int i, String str) {
        DialogDuaEditTextPart dialogDuaEditTextPart = new DialogDuaEditTextPart();
        Bundle bundle = new Bundle();
        bundle.putString(TXT_CONT_KEY, str);
        dialogDuaEditTextPart.setArguments(bundle);
        return dialogDuaEditTextPart;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.textCont = getArguments().getString(TXT_CONT_KEY);
        this.resInst = KoranResInst.getInstance(getActivity());
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.dialog_add_one_text, viewGroup, false);
        this.etText = ((TextInputLayout) inflate.findViewById(R.id.tilDialogAddCommonText)).getEditText();
        EditText editText = this.etText;
        editText.setSelection(editText.length());
        this.etText.setHint(getResources().getString(R.string.add_dua_title));
        this.etText.setText(this.textCont);
        this.etText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ing.galgaev.quran.dialog.DialogDuaEditTextPart.1
            @Override // android.widget.TextView.OnEditorActionListener
            public boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return false;
            }
        });
        this.textVer = getTargetRequestCode();
        Button button = (Button) inflate.findViewById(R.id.bt_add_res);
        int i = this.textVer;
        if (i == 1 || i == 2) {
            button.setOnClickListener(this);
        } else {
            button.setVisibility(8);
        }
        Button button2 = (Button) inflate.findViewById(R.id.bt____res_0x7f090065);
        Button button3 = (Button) inflate.findViewById(R.id.bt_cancel);
        button2.setOnClickListener(this);
        button3.setOnClickListener(this);
        return inflate;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Intent intent = new Intent();
        int id = view.getId();
        if (id == R.id.bt_add_res) {
            DialogDuaAddTextQuran newInstance = DialogDuaAddTextQuran.newInstance(this.nSura, this.nAya + 1);
            newInstance.setTargetFragment(this, this.textVer);
            newInstance.show(getFragmentManager(), "DialogDuaAddTextQuran");
        } else if (id == R.id.bt_cancel) {
            getTargetFragment().onActivityResult(this.textVer, 0, intent);
            dismiss();
        } else {
            if (id != R.id.bt____res_0x7f090065) {
                return;
            }
            intent.putExtra(TXT_CONT_KEY, this.etText.getText().toString());
            getTargetFragment().onActivityResult(this.textVer, -1, intent);
            dismiss();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        int intExtra = intent.getIntExtra("nomerSuri", 1);
        int intExtra2 = intent.getIntExtra("nomerAya", 1);
        Log.d(Log.MY_LOGS, intExtra + " , " + intExtra2);
        if (i2 == -1) {
            this.resInst.setSura_AyaPos(intExtra, intExtra2);
            setTextToEtView(i, intExtra, intExtra2);
        }
    }

    private void setTextToEtView(int i, int i2, int i3) {
        String stringARABIC;
        this.nSura = i2;
        this.nAya = i3;
        if (i == 1) {
            stringARABIC = this.resInst.getStringARABIC(true);
        } else {
            stringARABIC = i != 2 ? null : this.resInst.getStringPEREVOD();
        }
        this.etText.setText(((Object) this.etText.getText()) + stringARABIC + "(" + (i3 + 1) + ") ");
    }
}
