package app.sakina.reader.dialogs;

import android.app.Activity;
import android.app.DialogFragment;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ExpandableListView;
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.R;
import app.sakina.reader.adapters.JuzExpandableListAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.models.JuzChild;
import app.sakina.reader.models.JuzGroup;
import java.util.ArrayList;

public class DialogExtendedJuz extends DialogFragment {
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() {
        @Override
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            int identifier;
            if ((i2 == 0) | (i2 == 5)) {
                int i3 = i2 == 5 ? 2 : 1;
                identifier = DialogExtendedJuz.this.getResources().getIdentifier("hisb_" + ((i * 2) + i3), "array", "app.sakina.reader");
            } else {
                if (i2 >= 5) {
                    i2--;
                }
                identifier = DialogExtendedJuz.this.getResources().getIdentifier("rub_" + ((i * 8) + i2), "array", "app.sakina.reader");
            }
            int[] intArray = DialogExtendedJuz.this.getResources().getIntArray(identifier);
            AppLog.d(BookmarksDb.LOG_TAG, "nomerSuri = " + intArray[0] + " nomerAya = " + intArray[1]);
            Intent intent = new Intent();
            intent.setClass(DialogExtendedJuz.this.getActivity(), SurahListScreen.class);
            intent.putExtra("nomerSuri", intArray[0]);
            intent.putExtra("nomerAya", intArray[1] - 1);
            DialogExtendedJuz.this.startActivity(intent);
            return false;
        }
    };
    ExpandableListView listView;

    @Override
    public void onAttach(Activity activity) {
        super.onAttach(activity);
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Хизб");
        int i = 1;
        AppLog.d(BookmarksDb.LOG_TAG, "Диалог переданное значение = " + getArguments().getInt("SuraNumber", 1));
        View inflate = layoutInflater.inflate(R.layout.juze_list_expandable, viewGroup, false);
        this.listView = (ExpandableListView) inflate.findViewById(R.id.listExpan_Juze);
        String[] strArr = {null, " - Первая часть    (Рубʻ аль-хизб)", " - Вторая часть    (Рубʻ аль-хизб)", " - Третья часть    (Рубʻ аль-хизб)", " - Четвертая часть (Рубʻ аль-хизб)", null, " - Первая часть    (Рубʻ аль-хизб)", " - Вторая часть    (Рубʻ аль-хизб)", " - Третья часть    (Рубʻ аль-хизб)", " - Четвертая часть (Рубʻ аль-хизб)"};
        int[] iArr = {R.drawable.hisb_0, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_0, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold};
        ArrayList arrayList = new ArrayList();
        int i2 = 1;
        int i3 = 1;
        while (i2 <= 30) {
            JuzGroup juze_Group = new JuzGroup();
            ArrayList<JuzChild> arrayList2 = new ArrayList<>();
            int i4 = i3;
            int i5 = 1;
            while (i5 <= 10) {
                JuzChild juze_Child = new JuzChild();
                if ((i5 == i) || (i5 == 6)) {
                    if (i5 == i) {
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
                i = 1;
            }
            arrayList.add(juze_Group);
            i2++;
            i3 = i4;
            i = 1;
        }
        this.listView.setAdapter(new JuzExpandableListAdapter(getActivity(), arrayList));
        this.listView.setOnChildClickListener(this.childClick);
        DisplayMetrics displayMetrics = new DisplayMetrics();
        getActivity().getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
        int i6 = displayMetrics.widthPixels;
        this.listView.setIndicatorBounds(i6 - GetPixelFromDips(50.0f), i6 - GetPixelFromDips(10.0f));
        return inflate;
    }

    public int GetPixelFromDips(float f) {
        return (int) ((f * getResources().getDisplayMetrics().density) + 0.5f);
    }

    @Override
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
    }
}
