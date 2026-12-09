package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatDialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.Panel_Construction;
import java.util.ArrayList;
import java.util.LinkedHashSet;

/* loaded from: classes.dex */
public class DialogAddStar extends AppCompatDialogFragment implements View.OnClickListener {
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    ArrayList<String> arrayStars = new ArrayList<>();
    int dialogAya;
    int dialogSura;
    EditText edTextComment;
    SharedPreferences sPref;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.sPref = PreferenceManager.getDefaultSharedPreferences(getActivity());
        getDialog().setTitle(Panel_Construction.BOOKMARK_ADD);
        View inflate = layoutInflater.inflate(R.layout.dialog_add_star, viewGroup, false);
        Bundle arguments = getArguments();
        this.dialogSura = arguments.getInt("SuraNumber", 1);
        this.dialogAya = arguments.getInt("AyaNumber", 1);
        this.edTextComment = (EditText) inflate.findViewById(R.id.et_add_star);
        ((Button) inflate.findViewById(R.id.btnAddStar)).setOnClickListener(this);
        return inflate;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view.getId() != R.id.btnAddStar) {
            return;
        }
        readFromPref();
        if (this.edTextComment.getText().toString().equals("")) {
            this.arrayStars.add(this.dialogSura + "," + this.dialogAya);
        } else {
            this.arrayStars.add(this.dialogSura + "," + this.dialogAya + "&" + ((Object) this.edTextComment.getText()));
        }
        savePref();
        Toast.makeText(getActivity(), "Закладка Добавлена", 0).show();
        dismiss();
    }

    private void readFromPref() {
        int i = this.sPref.getInt("Stars_size", 0);
        for (int i2 = 0; i2 < i; i2++) {
            this.arrayStars.add(this.sPref.getString(DialogAddStarOldForPage.SPREF_STARS + i2, null));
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
        edit.apply();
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
