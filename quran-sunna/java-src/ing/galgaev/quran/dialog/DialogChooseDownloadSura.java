package ing.galgaev.quran.dialog;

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
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranDownloadSursAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.hoiceAyaNumbers;
import ing.galgaev.quran.objects.SelectableRow_Obj;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class DialogChooseDownloadSura extends DialogFragment implements View.OnClickListener {
    QuranDownloadSursAdapter adapter;
    hoiceAyaNumbers downloadListExport;
    boolean firstPush = true;

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.app.Fragment
    public void onAttach(Activity activity) {
        super.onAttach(activity);
        this.downloadListExport = (hoiceAyaNumbers) activity;
    }

    @Override // android.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Выбрать суры");
        View inflate = layoutInflater.inflate(R.layout.quran_download_sura_choose, viewGroup, false);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 114; i++) {
            arrayList.add(new SelectableRow_Obj(i, KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration()[i] + " - " + KoranResInst.getInstance(getActivity()).getSursTitles_Perevod()[i], false));
        }
        this.adapter = new QuranDownloadSursAdapter(getActivity(), R.layout.quran_download_audio_sura_item, arrayList);
        ((ListView) inflate.findViewById(R.id.lv_choose_DL_surs)).setAdapter((ListAdapter) this.adapter);
        ((Button) inflate.findViewById(R.id.bt_Ok_Choosed)).setOnClickListener(this);
        ((Button) inflate.findViewById(R.id.btChooseNo_All)).setOnClickListener(this);
        return inflate;
    }

    @Override // android.view.View.OnClickListener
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
        ArrayList<SelectableRow_Obj> arrayList2 = this.adapter.loadsurList;
        for (int i = 0; i < arrayList2.size(); i++) {
            SelectableRow_Obj selectableRow_Obj = arrayList2.get(i);
            if (selectableRow_Obj.isSelected()) {
                arrayList.add(Integer.valueOf(selectableRow_Obj.getPos() + 1));
            }
        }
        this.downloadListExport.suraNumsInterface(arrayList);
        dismiss();
    }

    private void izmenitCheckBt(boolean z) {
        ArrayList<SelectableRow_Obj> arrayList = this.adapter.loadsurList;
        for (int i = 0; i < arrayList.size(); i++) {
            arrayList.get(i).setSelected(z);
        }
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
