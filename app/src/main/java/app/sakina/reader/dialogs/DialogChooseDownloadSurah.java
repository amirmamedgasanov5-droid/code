package app.sakina.reader.dialogs;

import android.app.Activity;
import android.app.DialogFragment;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ListAdapter;
import android.widget.ListView;
import app.sakina.reader.R;
import app.sakina.reader.adapters.QuranDownloadSurahsAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.contracts.AyahChoiceListener;
import app.sakina.reader.models.SelectableRow;
import java.util.ArrayList;

public class DialogChooseDownloadSurah extends DialogFragment implements View.OnClickListener {
    QuranDownloadSurahsAdapter adapter;
    AyahChoiceListener downloadListExport;
    boolean firstPush = true;

    @Override
    public void onAttach(Activity activity) {
        super.onAttach(activity);
        this.downloadListExport = (AyahChoiceListener) activity;
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Выбрать суры");
        View inflate = layoutInflater.inflate(R.layout.quran_download_sura_choose, viewGroup, false);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 114; i++) {
            arrayList.add(new SelectableRow(i, QuranTextProvider.getInstance(getActivity()).getSursTitles_Transliteration()[i] + " - " + QuranTextProvider.getInstance(getActivity()).getSursTitles_Perevod()[i], false));
        }
        this.adapter = new QuranDownloadSurahsAdapter(getActivity(), R.layout.quran_download_audio_sura_item, arrayList);
        ((ListView) inflate.findViewById(R.id.lv_choose_DL_surs)).setAdapter((ListAdapter) this.adapter);
        ((Button) inflate.findViewById(R.id.bt_Ok_Choosed)).setOnClickListener(this);
        ((Button) inflate.findViewById(R.id.btChooseNo_All)).setOnClickListener(this);
        return inflate;
    }

    @Override
    public void onClick(View view) {
        int id = view.getId();
        if (id == R.id.btChooseNo_All) {
            if (this.firstPush) {
                izmenitCheckBt(true);
                this.firstPush = false;
            } else {
                izmenitCheckBt(false);
                this.firstPush = true;
            }
            this.adapter.notifyDataSetChanged();
            return;
        }
        if (id != R.id.bt_Ok_Choosed) {
            return;
        }
        ArrayList<Integer> arrayList = new ArrayList<>();
        ArrayList<SelectableRow> arrayList2 = this.adapter.loadsurList;
        for (int i = 0; i < arrayList2.size(); i++) {
            SelectableRow selectableRow_Obj = arrayList2.get(i);
            if (selectableRow_Obj.isSelected()) {
                arrayList.add(Integer.valueOf(selectableRow_Obj.getPos() + 1));
            }
        }
        this.downloadListExport.suraNumsInterface(arrayList);
        dismiss();
    }

    private void izmenitCheckBt(boolean z) {
        ArrayList<SelectableRow> arrayList = this.adapter.loadsurList;
        for (int i = 0; i < arrayList.size(); i++) {
            arrayList.get(i).setSelected(z);
        }
    }

    @Override
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        AppLog.d(BookmarksDb.LOG_TAG, "Dialog 1: onCancel");
    }
}
