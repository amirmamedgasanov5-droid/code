package app.sakina.reader.dialogs;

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
import app.sakina.reader.R;
import app.sakina.reader.adapters.QuranSelecTextAdapterRecycler;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.search.QuranSearchAll;
import app.sakina.reader.contracts.DownloadTextInterface;
import app.sakina.reader.models.SelectableText;
import app.sakina.reader.widgets.ToastBar;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

public class DialogChooseTextAndDownload extends Fragment implements DownloadTextInterface {
    QuranSelecTextAdapterRecycler adapter;
    private Set<String> findInTextSet;
    private String otKogoPrishol;
    private SharedPreferences sp_Menu;
    private String vaiQURANdir;

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.otKogoPrishol = arguments.getString(StartQuranMode.WHAT_QURAN_KEY);
            if (this.otKogoPrishol.equals(QuranSearchAll.SEARCH_MODEL)) {
                this.findInTextSet = this.sp_Menu.getStringSet(QuranSearchAll.FIND_IN_TEXTS_KEY, new HashSet(Arrays.asList(QuranSearchAll.SET_DEF_VALUES)));
            }
        }
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        this.vaiQURANdir = AppFolders.getPath_vaiQuran(getActivity());
        File file = new File(this.vaiQURANdir + DialogMushaf.DB_TXT_FOLDER);
        if (!file.exists()) {
            file.mkdirs();
        }
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new QuranSelecTextAdapterRecycler(getActivity(), this, makeList());
        recyclerView.setAdapter(this.adapter);
        return recyclerView;
    }

    private ArrayList<SelectableText> makeList() {
        ArrayList<SelectableText> arrayList = new ArrayList<>();
        int i = 0;
        for (int i2 = 0; i2 < DialogMushaf.VALUES_FIND_IN.length; i2++) {
            String str = DialogMushaf.VALUES_FIND_IN[i2];
            boolean isExistDB = DialogMushaf.isExistDB(getActivity(), str);
            SelectableText selectableQTEXT_Obj = new SelectableText(i2, str, isExistDB, this.findInTextSet.contains(str));
            if (isExistDB) {
                arrayList.add(i, selectableQTEXT_Obj);
                i++;
            } else {
                arrayList.add(selectableQTEXT_Obj);
            }
        }
        return arrayList;
    }

    @Override
    public void onActivityResult(int i, int i2, Intent intent) {
        if (i != 10001) {
            return;
        }
        if (i2 == -1) {
            intent.getStringExtra(DialogMushaf.DIALOG_PROGRESS_TXT_KEY_TYPE);
            intent.getStringExtra(DialogMushaf.DIALOG_PROGRESS_DB_TXT);
            this.adapter.setNewData(makeList());
        } else if (i2 == 0) {
            new ToastBar(getActivity(), getString(R.string.msg_dowload_error), 80, 100, 0);
        }
    }

    @Override
    public void dowloadTextBegin(String str, String str2) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getActivity().getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            boolean isZipFile = DialogMushaf.isZipFile(str2);
            String str3 = isZipFile ? ".zip" : "";
            AppLog.d(BookmarksDb.LOG_TAG, "Пробую загрузить " + DialogMushaf.dbPathMaker(getActivity(), str2) + str3);
            String str4 = DialogMushaf.DB_URL_BEGIN + str2 + str3;
            String str5 = DialogMushaf.dbPathMaker(getActivity(), str2) + str3;
            AppLog.d(BookmarksDb.LOG_TAG, "text_pref_key " + str);
            AppLog.d(BookmarksDb.LOG_TAG, "file_Name " + str2);
            AppLog.d(BookmarksDb.LOG_TAG, "db_URL " + str4);
            AppLog.d(BookmarksDb.LOG_TAG, "localPath " + str5);
            AppLog.d(BookmarksDb.LOG_TAG, "isZip " + isZipFile);
            DialogDowloadProgress newInstance = DialogDowloadProgress.newInstance(isZipFile, str, str2, str4, str5);
            newInstance.setTargetFragment(this, DialogMushaf.DIALOG_FRAGMENT_PROGRESS);
            newInstance.show(getFragmentManager(), "DialogDowloadProgress");
            return;
        }
        new ToastBar(getActivity(), "Включите Интернет", 80, 100);
    }

    @Override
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
        new ToastBar(getActivity(), str, 80, 100);
    }
}
