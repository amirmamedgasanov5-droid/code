package ing.galgaev.quran.tab_frags;

import android.app.DialogFragment;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ExpandableListView;
import android.widget.ListView;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.Widget;
import ing.galgaev.quran.activity.JuzeExt;
import ing.galgaev.quran.adapters.QuranJuzeExpChapterAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogExtendedJuze;
import ing.galgaev.quran.objects.Juze_Child;
import ing.galgaev.quran.objects.Juze_Group;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class QuranFragmentOLD extends Fragment {
    DialogFragment dlgExtendedJuze;
    DialogFragment dlgGoToAya;
    ExpandableListView explvJuzeChapter;
    ListView lvMainChapter;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.tab_frags.QuranFragmentOLD.1
        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            if (((MyApp) QuranFragmentOLD.this.getActivity().getApplication()).listMiX != null) {
                ((MyApp) QuranFragmentOLD.this.getActivity().getApplication()).listMiX.someEvent(i + 1, 0);
                QuranFragmentOLD.this.getActivity().finish();
            } else {
                Intent intent = new Intent();
                intent.setClass(QuranFragmentOLD.this.getActivity(), Q_ListMiX.class);
                intent.putExtra("nomerSuri", i + 1);
                QuranFragmentOLD.this.startActivity(intent);
            }
        }
    };
    AdapterView.OnItemLongClickListener itemlonglistner = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.tab_frags.QuranFragmentOLD.2
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            Bundle bundle = new Bundle();
            bundle.putInt("SuraNumber", i);
            QuranFragmentOLD.this.dlgGoToAya.setArguments(bundle);
            QuranFragmentOLD.this.dlgGoToAya.show(QuranFragmentOLD.this.getActivity().getFragmentManager(), "dlgGoToAya");
            return true;
        }
    };
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() { // from class: ing.galgaev.quran.tab_frags.QuranFragmentOLD.3
        @Override // android.widget.ExpandableListView.OnChildClickListener
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            int identifier;
            if ((i2 == 0) | (i2 == 5)) {
                int i3 = i2 == 5 ? 2 : 1;
                identifier = QuranFragmentOLD.this.getResources().getIdentifier("hisb_" + ((i * 2) + i3), "array", "ing.galgaev.quran");
            } else {
                if (i2 >= 5) {
                    i2--;
                }
                identifier = QuranFragmentOLD.this.getResources().getIdentifier("rub_" + ((i * 8) + i2), "array", "ing.galgaev.quran");
            }
            int[] intArray = QuranFragmentOLD.this.getResources().getIntArray(identifier);
            Log.d(DB_GBookmarks.LOG_TAG, "nomerSuri = " + intArray[0] + " nomerAya = " + intArray[1]);
            Intent intent = new Intent();
            intent.setClass(QuranFragmentOLD.this.getActivity(), Q_ListMiX.class);
            intent.putExtra("nomerSuri", intArray[0]);
            intent.putExtra("nomerAya", intArray[1] - 1);
            QuranFragmentOLD.this.startActivity(intent);
            return false;
        }
    };
    AdapterView.OnItemLongClickListener juzeItemlonglistner = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.tab_frags.QuranFragmentOLD.4
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            int packedPositionGroup = ExpandableListView.getPackedPositionGroup(j);
            Intent intent = new Intent();
            intent.putExtra("pos", packedPositionGroup);
            intent.setClass(QuranFragmentOLD.this.getActivity(), JuzeExt.class);
            QuranFragmentOLD.this.startActivity(intent);
            return true;
        }
    };

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.dlgExtendedJuze = new DialogExtendedJuze();
        View inflate = layoutInflater.inflate(R.layout.quran_chapter_two_listview_expand_old, viewGroup, false);
        juzeContent(inflate);
        return inflate;
    }

    private void juzeContent(View view) {
        this.explvJuzeChapter = (ExpandableListView) view.findViewById(R.id.juzeChapter_exp_list);
        int i = 10;
        String[] strArr = {null, Widget.WG_QURAN, Widget.WG_QURAN_STARS, Widget.WG_ULYAMA, Widget.WG_AZKAR_STAR, null, Widget.WG_QURAN, Widget.WG_QURAN_STARS, Widget.WG_ULYAMA, Widget.WG_AZKAR_STAR};
        int[] iArr = {R.drawable.hisb_0, R.drawable.hisb_1, R.drawable.hisb_2, R.drawable.hisb_3, R.drawable.hisb_4, R.drawable.hisb_5, R.drawable.hisb_6, R.drawable.hisb_7, R.drawable.hisb_8, R.drawable.hisb_9};
        ArrayList arrayList = new ArrayList();
        int i2 = 1;
        int i3 = 1;
        while (i2 <= 30) {
            Juze_Group juze_Group = new Juze_Group();
            ArrayList<Juze_Child> arrayList2 = new ArrayList<>();
            int i4 = i3;
            int i5 = 1;
            while (i5 <= i) {
                Juze_Child juze_Child = new Juze_Child();
                if ((i5 == 1) || (i5 == 6)) {
                    if (i5 == 1) {
                        juze_Child.setJuzeName("Хизб 1 (" + i4 + ")");
                    }
                    if (i5 == 6) {
                        juze_Child.setJuzeName("Хизб 2 (" + i4 + ")");
                    }
                    i4++;
                } else {
                    juze_Child.setJuzeName(strArr[i5 - 1]);
                }
                juze_Child.setImage(iArr[i5 - 1]);
                arrayList2.add(juze_Child);
                juze_Group.setSpisokChildov(arrayList2);
                i5++;
                i = 10;
            }
            arrayList.add(juze_Group);
            i2++;
            i3 = i4;
            i = 10;
        }
        this.explvJuzeChapter.setAdapter(new QuranJuzeExpChapterAdapter(getActivity(), arrayList));
        this.explvJuzeChapter.setOnChildClickListener(this.childClick);
        this.explvJuzeChapter.setOnItemLongClickListener(this.juzeItemlonglistner);
    }
}
