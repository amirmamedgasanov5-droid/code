package ing.galgaev.quran.dialog;

import android.content.Intent;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranSelecTextAdapteRecyle;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.find.QSearchAll;
import ing.galgaev.quran.intrface.DownloadTextInterface;
import ing.galgaev.quran.objects.SelectableQTEXT_Obj;
import ing.galgaev.quran.saview.VaiToast;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class DialogChooseTextAndDownload extends Fragment implements DownloadTextInterface {
    QuranSelecTextAdapteRecyle adapter;
    private Set<String> findInTextSet;
    private String otKogoPrishol;
    private SharedPreferences sp_Menu;
    private String vaiQURANdir;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.otKogoPrishol = arguments.getString(StartQuranMode.WHAT_QURAN_KEY);
            if (this.otKogoPrishol.equals(QSearchAll.SEARCH_MODEL)) {
                this.findInTextSet = this.sp_Menu.getStringSet(QSearchAll.FIND_IN_TEXTS_KEY, new HashSet(Arrays.asList(QSearchAll.SET_DEF_VALUES)));
            }
        }
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        this.vaiQURANdir = VaiFolder.getPath_vaiQuran(getActivity());
        File file = new File(this.vaiQURANdir + DialogMushaf.DB_TXT_FOLDER);
        if (!file.exists()) {
            file.mkdirs();
        }
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new QuranSelecTextAdapteRecyle(getActivity(), this, makeList());
        recyclerView.setAdapter(this.adapter);
        return recyclerView;
    }

    private ArrayList<SelectableQTEXT_Obj> makeList() {
        ArrayList<SelectableQTEXT_Obj> arrayList = new ArrayList<>();
        int i = 0;
        for (int i2 = 0; i2 < DialogMushaf.VALUES_FIND_IN.length; i2++) {
            String str = DialogMushaf.VALUES_FIND_IN[i2];
            boolean isExistDB = DialogMushaf.isExistDB(getActivity(), str);
            SelectableQTEXT_Obj selectableQTEXT_Obj = new SelectableQTEXT_Obj(i2, str, isExistDB, this.findInTextSet.contains(str));
            if (isExistDB) {
                arrayList.add(i, selectableQTEXT_Obj);
                i++;
            } else {
                arrayList.add(selectableQTEXT_Obj);
            }
        }
        return arrayList;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        if (i != 10001) {
            return;
        }
        if (i2 == -1) {
            intent.getStringExtra(DialogMushaf.DIALOG_PROGRESS_TXT_KEY_TYPE);
            intent.getStringExtra(DialogMushaf.DIALOG_PROGRESS_DB_TXT);
            this.adapter.setNewData(makeList());
        } else if (i2 == 0) {
            new VaiToast(getActivity(), getString(R.string.msg_dowload_error), 80, 100, 0);
        }
    }

    @Override // ing.galgaev.quran.intrface.DownloadTextInterface
    public void dowloadTextBegin(String str, String str2) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getActivity().getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            boolean isZipFile = DialogMushaf.isZipFile(str2);
            String str3 = isZipFile ? ".zip" : "";
            Log.d(DB_GBookmarks.LOG_TAG, "Пробую загрузить " + DialogMushaf.dbPathMaker(getActivity(), str2) + str3);
            String str4 = DialogMushaf.DB_URL_BEGIN + str2 + str3;
            String str5 = DialogMushaf.dbPathMaker(getActivity(), str2) + str3;
            Log.d(DB_GBookmarks.LOG_TAG, "text_pref_key " + str);
            Log.d(DB_GBookmarks.LOG_TAG, "file_Name " + str2);
            Log.d(DB_GBookmarks.LOG_TAG, "db_URL " + str4);
            Log.d(DB_GBookmarks.LOG_TAG, "localPath " + str5);
            Log.d(DB_GBookmarks.LOG_TAG, "isZip " + isZipFile);
            DialogDowloadProgress newInstance = DialogDowloadProgress.newInstance(isZipFile, str, str2, str4, str5);
            newInstance.setTargetFragment(this, DialogMushaf.DIALOG_FRAGMENT_PROGRESS);
            newInstance.show(getFragmentManager(), "DialogDowloadProgress");
            return;
        }
        new VaiToast(getActivity(), "Включите Интернет", 80, 100);
    }

    @Override // ing.galgaev.quran.intrface.DownloadTextInterface
    public void deleteDB(String str) {
        File file = new File(this.vaiQURANdir + DialogMushaf.DB_TXT_FOLDER + str);
        if (file.exists()) {
            file.delete();
            this.adapter.setNewData(makeList());
            showToast("Текст Удалён <br>" + DialogMushaf.Mushaf.getTitleByKey(getActivity(), str));
            if (str.equals(this.sp_Menu.getString("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key))) {
                this.sp_Menu.edit().putString("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key).commit();
            } else if (str.equals(this.sp_Menu.getString("Choose_Tafsir", DialogMushaf.Mushaf.T_SAADI_RU.key))) {
                this.sp_Menu.edit().putString("Choose_Tafsir", DialogMushaf.Mushaf.T_SAADI_RU.key).commit();
                DialogMushaf.setRuFontPerevod(this.sp_Menu.edit());
            }
        }
    }

    private void showToast(String str) {
        new VaiToast(getActivity(), str, 80, 100);
    }
}
