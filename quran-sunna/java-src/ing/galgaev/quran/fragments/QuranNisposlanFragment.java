package ing.galgaev.quran.fragments;

import android.app.DialogFragment;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import androidx.appcompat.app.AppCompatDialogFragment;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranChapterAdapter;
import ing.galgaev.quran.dialog.DialogExtendedJuze;
import ing.galgaev.quran.dialog.DialogGoToAya;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.objects.QuranSort_Objs;

/* loaded from: classes.dex */
public class QuranNisposlanFragment extends Fragment implements View.OnClickListener, MyAdapterClickListner {
    QuranChapterAdapter adapter;
    private Button btChronos;
    private Button btMedin;
    private Button btMekka;
    DialogFragment dlgExtendedJuze;
    AppCompatDialogFragment dlgGoToAya;
    private boolean isChronology;
    private boolean isMekkanSurs;
    RecyclerView lvMainChapter;
    int[] nisPOSlan;
    QuranSort_Objs quranSortingObject;
    private int stateSort = 0;
    final int SORT_NONE = 0;
    final int SORT_CHRONOLOGY = 1;
    final int SORT_COLOR = 2;
    private int statePlace = 0;
    final int PLACE_ALL = 0;
    final int PLACE_MEKKA = 1;
    final int PLACE_MEDINA = 2;
    int pushedBtColor = R.drawable.quran_nisposlan_bottom_state_press;
    int defualtStyle = R.drawable.krepost_groups_bottom_states;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.quran_nisposlan, viewGroup, false);
        this.btChronos = (Button) inflate.findViewById(R.id.btnChronologic);
        setButtomData(this.btChronos);
        this.btMekka = (Button) inflate.findViewById(R.id.btnMekka);
        setButtomData(this.btMekka);
        this.btMedin = (Button) inflate.findViewById(R.id.btnMedina);
        setButtomData(this.btMedin);
        this.quranSortingObject = new QuranSort_Objs();
        this.lvMainChapter = (RecyclerView) inflate.findViewById(R.id.quran_nisposlan_Chapter);
        RecyclerView recyclerView = this.lvMainChapter;
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new QuranChapterAdapter(getActivity(), this.quranSortingObject, this);
        this.lvMainChapter.setAdapter(this.adapter);
        this.dlgGoToAya = new DialogGoToAya();
        this.dlgExtendedJuze = new DialogExtendedJuze();
        this.nisPOSlan = getResources().getIntArray(R.array.poryadok_snisposlaniya);
        return inflate;
    }

    private void setButtomData(Button button) {
        button.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.btnChronologic /* 2131296362 */:
                if (!this.quranSortingObject.isSortChrono()) {
                    this.quranSortingObject.setSortChrono();
                    this.btChronos.setBackgroundResource(this.pushedBtColor);
                } else {
                    this.quranSortingObject.setSortNone();
                    styleRESET(this.btChronos);
                }
                this.quranSortingObject.setPlaceALL();
                styleRESET(this.btMekka);
                styleRESET(this.btMedin);
                refreshAdapter();
                break;
            case R.id.btnMedina /* 2131296368 */:
                if (!this.quranSortingObject.isPlaceMedina()) {
                    this.quranSortingObject.setPlaceMedina();
                    this.btMedin.setBackgroundResource(this.pushedBtColor);
                    styleRESET(this.btMekka);
                } else {
                    this.quranSortingObject.setPlaceALL();
                    styleRESET(this.btMedin);
                }
                this.quranSortingObject.setSortNone();
                styleRESET(this.btChronos);
                refreshAdapter();
                break;
            case R.id.btnMekka /* 2131296369 */:
                if (!this.quranSortingObject.isPlaceMekka()) {
                    this.quranSortingObject.setPlaceMekka();
                    this.btMekka.setBackgroundResource(this.pushedBtColor);
                    styleRESET(this.btMedin);
                } else {
                    this.quranSortingObject.setPlaceALL();
                    styleRESET(this.btMekka);
                }
                this.quranSortingObject.setSortNone();
                styleRESET(this.btChronos);
                refreshAdapter();
                break;
        }
    }

    private void refreshAdapter() {
        this.adapter.setNewSorting(this.quranSortingObject);
    }

    private void styleRESET(Button button) {
        button.setBackgroundResource(this.defualtStyle);
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
        if (!this.quranSortingObject.isPlaceALL()) {
            i = this.quranSortingObject.getPlacePos(i);
        }
        if (this.quranSortingObject.isSortChrono()) {
            i = this.quranSortingObject.getPoryadokPos(i);
        }
        if (((MyApp) getActivity().getApplication()).listMiX != null) {
            ((MyApp) getActivity().getApplication()).listMiX.someEvent(i, 0);
            getActivity().finish();
        } else {
            Intent intent = new Intent();
            intent.setClass(getActivity(), Q_ListMiX.class);
            intent.putExtra("nomerSuri", i + 1);
            startActivity(intent);
        }
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
        if (!this.quranSortingObject.isPlaceALL()) {
            i = this.quranSortingObject.getPlacePos(i);
        }
        if (this.quranSortingObject.isSortChrono()) {
            i = this.quranSortingObject.getPoryadokPos(i);
        }
        Bundle bundle = new Bundle();
        bundle.putInt("SuraNumber", i);
        this.dlgGoToAya.setArguments(bundle);
        this.dlgGoToAya.show(getActivity().getSupportFragmentManager(), "dlgGoToAya");
    }
}
