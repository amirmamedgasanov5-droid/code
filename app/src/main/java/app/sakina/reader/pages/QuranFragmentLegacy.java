package app.sakina.reader.pages;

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
import app.sakina.reader.ReaderApp;
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.R;
import app.sakina.reader.ReminderWidget;
import app.sakina.reader.screens.JuzDetailsActivity;
import app.sakina.reader.adapters.QuranJuzExpandableChapterAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.dialogs.DialogExtendedJuz;
import app.sakina.reader.models.JuzChild;
import app.sakina.reader.models.JuzGroup;
import java.util.ArrayList;

public class QuranFragmentLegacy extends Fragment {
    DialogFragment dlgExtendedJuze;
    DialogFragment dlgGoToAya;
    ExpandableListView explvJuzeChapter;
    ListView lvMainChapter;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() {
        @Override
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            if (((ReaderApp) QuranFragmentLegacy.this.getActivity().getApplication()).listMiX != null) {
                ((ReaderApp) QuranFragmentLegacy.this.getActivity().getApplication()).listMiX.someEvent(i + 1, 0);
                QuranFragmentLegacy.this.getActivity().finish();
            } else {
                Intent intent = new Intent();
                intent.setClass(QuranFragmentLegacy.this.getActivity(), SurahListScreen.class);
                intent.putExtra("nomerSuri", i + 1);
                QuranFragmentLegacy.this.startActivity(intent);
            }
        }
    };
    AdapterView.OnItemLongClickListener itemlonglistner = new AdapterView.OnItemLongClickListener() {
        @Override
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            Bundle bundle = new Bundle();
            bundle.putInt("SuraNumber", i);
            QuranFragmentLegacy.this.dlgGoToAya.setArguments(bundle);
            QuranFragmentLegacy.this.dlgGoToAya.show(QuranFragmentLegacy.this.getActivity().getFragmentManager(), "dlgGoToAya");
            return true;
        }
    };
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() {
        @Override
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            int identifier;
            if ((i2 == 0) | (i2 == 5)) {
                int i3 = i2 == 5 ? 2 : 1;
                identifier = QuranFragmentLegacy.this.getResources().getIdentifier("hisb_" + ((i * 2) + i3), "array", "app.sakina.reader");
            } else {
                if (i2 >= 5) {
                    i2--;
                }
                identifier = QuranFragmentLegacy.this.getResources().getIdentifier("rub_" + ((i * 8) + i2), "array", "app.sakina.reader");
            }
            int[] intArray = QuranFragmentLegacy.this.getResources().getIntArray(identifier);
            AppLog.d(BookmarksDb.LOG_TAG, "nomerSuri = " + intArray[0] + " nomerAya = " + intArray[1]);
            Intent intent = new Intent();
            intent.setClass(QuranFragmentLegacy.this.getActivity(), SurahListScreen.class);
            intent.putExtra("nomerSuri", intArray[0]);
            intent.putExtra("nomerAya", intArray[1] - 1);
            QuranFragmentLegacy.this.startActivity(intent);
            return false;
        }
    };
    AdapterView.OnItemLongClickListener juzeItemlonglistner = new AdapterView.OnItemLongClickListener() {
        @Override
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            int packedPositionGroup = ExpandableListView.getPackedPositionGroup(j);
            Intent intent = new Intent();
            intent.putExtra("pos", packedPositionGroup);
            intent.setClass(QuranFragmentLegacy.this.getActivity(), JuzDetailsActivity.class);
            QuranFragmentLegacy.this.startActivity(intent);
            return true;
        }
    };

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.dlgExtendedJuze = new DialogExtendedJuz();
        View inflate = layoutInflater.inflate(R.layout.quran_chapter_two_listview_expand_old, viewGroup, false);
        juzeContent(inflate);
        return inflate;
    }

    private void juzeContent(View view) {
        this.explvJuzeChapter = (ExpandableListView) view.findViewById(R.id.juzeChapter_exp_list);
        int i = 10;
        String[] strArr = {null, ReminderWidget.WG_QURAN, ReminderWidget.WG_QURAN_STARS, ReminderWidget.WG_ULYAMA, ReminderWidget.WG_AZKAR_STAR, null, ReminderWidget.WG_QURAN, ReminderWidget.WG_QURAN_STARS, ReminderWidget.WG_ULYAMA, ReminderWidget.WG_AZKAR_STAR};
        int[] iArr = {R.drawable.hisb_0, R.drawable.hisb_1, R.drawable.hisb_2, R.drawable.hisb_3, R.drawable.hisb_4, R.drawable.hisb_5, R.drawable.hisb_6, R.drawable.hisb_7, R.drawable.hisb_8, R.drawable.hisb_9};
        ArrayList arrayList = new ArrayList();
        int i2 = 1;
        int i3 = 1;
        while (i2 <= 30) {
            JuzGroup juze_Group = new JuzGroup();
            ArrayList<JuzChild> arrayList2 = new ArrayList<>();
            int i4 = i3;
            int i5 = 1;
            while (i5 <= i) {
                JuzChild juze_Child = new JuzChild();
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
        this.explvJuzeChapter.setAdapter(new QuranJuzExpandableChapterAdapter(getActivity(), arrayList));
        this.explvJuzeChapter.setOnChildClickListener(this.childClick);
        this.explvJuzeChapter.setOnItemLongClickListener(this.juzeItemlonglistner);
    }
}
