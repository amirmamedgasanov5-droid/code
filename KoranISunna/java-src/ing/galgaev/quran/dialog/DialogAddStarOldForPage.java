package ing.galgaev.quran.dialog;

import android.app.DialogFragment;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.Toast;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.objects.Panel_Construction;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class DialogAddStarOldForPage extends DialogFragment implements View.OnClickListener {
    public static final String SPREF_STARS = "Star_";
    Set<String> allStars;
    int dialogPNumber;
    EditText edTextComment;
    SharedPreferences sPref;
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    ArrayList<String> arrayStars = new ArrayList<>();

    @Override // android.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.sPref = getActivity().getSharedPreferences("pref_QuranPapper", 0);
        getDialog().setTitle(Panel_Construction.BOOKMARK_ADD);
        View inflate = layoutInflater.inflate(R.layout.dialog_add_star, viewGroup, false);
        this.dialogPNumber = getArguments().getInt("QuranPageNumber", 1);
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
            this.allStars.add(this.dialogPNumber + "");
        } else {
            this.allStars.add(this.dialogPNumber + "&" + ((Object) this.edTextComment.getText()));
        }
        savePref();
        Toast.makeText(getActivity(), "Закладка Добавлена", 0).show();
        dismiss();
    }

    private void readFromPref() {
        this.allStars = this.sPref.getStringSet(SPREF_STARS, new LinkedHashSet());
    }

    private void savePref() {
        new ArrayList(new LinkedHashSet(this.arrayStars));
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putBoolean("keyStarsChanged", true);
        edit.putStringSet(SPREF_STARS, this.allStars);
        edit.apply();
    }

    private void changeStarState(View view, String str) {
        if (((CheckBox) view).isChecked()) {
            if (!this.arrayStars.contains(str)) {
                this.arrayStars.add(str);
            }
            Log.d(DB_GBookmarks.LOG_TAG, "ДОБАВИЛ " + str + UtilsTime.PROBEL + this.arrayStars.size());
            return;
        }
        if (this.arrayStars.contains(str)) {
            this.arrayStars.remove(str);
        }
        Log.d(DB_GBookmarks.LOG_TAG, "УДАЛИЛ " + str + UtilsTime.PROBEL + this.arrayStars.size());
    }

    private void readFromPref_OLD() {
        int i = this.sPref.getInt("Stars_size", 0);
        for (int i2 = 0; i2 < i; i2++) {
            this.arrayStars.add(this.sPref.getString(SPREF_STARS + i2, null));
        }
    }

    private void savePref_OLD() {
        ArrayList arrayList = new ArrayList(new LinkedHashSet(this.arrayStars));
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putBoolean("keyStarsChanged", true);
        edit.putInt("Stars_size", arrayList.size());
        for (int i = 0; i < arrayList.size(); i++) {
            edit.remove(SPREF_STARS + i);
            edit.putString(SPREF_STARS + i, (String) arrayList.get(i));
        }
        edit.apply();
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        Log.d(DB_GBookmarks.LOG_TAG, "Dialog 1: onCancel");
    }
}
