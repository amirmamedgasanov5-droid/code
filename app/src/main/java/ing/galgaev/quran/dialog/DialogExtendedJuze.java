package ing.galgaev.quran.dialog;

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
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.JuzeExpandableListAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.Juze_Child;
import ing.galgaev.quran.objects.Juze_Group;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class DialogExtendedJuze extends DialogFragment {
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() { // from class: ing.galgaev.quran.dialog.DialogExtendedJuze.1
        @Override // android.widget.ExpandableListView.OnChildClickListener
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            int identifier;
            if ((i2 == 0) | (i2 == 5)) {
                int i3 = i2 == 5 ? 2 : 1;
                identifier = DialogExtendedJuze.this.getResources().getIdentifier("hisb_" + ((i * 2) + i3), "array", "ing.galgaev.quran");
            } else {
                if (i2 >= 5) {
                    i2--;
                }
                identifier = DialogExtendedJuze.this.getResources().getIdentifier("rub_" + ((i * 8) + i2), "array", "ing.galgaev.quran");
            }
            int[] intArray = DialogExtendedJuze.this.getResources().getIntArray(identifier);
            Log.d(DB_GBookmarks.LOG_TAG, "nomerSuri = " + intArray[0] + " nomerAya = " + intArray[1]);
            Intent intent = new Intent();
            intent.setClass(DialogExtendedJuze.this.getActivity(), Q_ListMiX.class);
            intent.putExtra("nomerSuri", intArray[0]);
            intent.putExtra("nomerAya", intArray[1] - 1);
            DialogExtendedJuze.this.startActivity(intent);
            return false;
        }
    };
    ExpandableListView listView;

    @Override // android.app.Fragment
    public void onAttach(Activity activity) {
        super.onAttach(activity);
    }

    @Override // android.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Хизб");
        int i = 1;
        Log.d(DB_GBookmarks.LOG_TAG, "Диалог переданное значение = " + getArguments().getInt("SuraNumber", 1));
        View inflate = layoutInflater.inflate(R.layout.juze_list_expandable, viewGroup, false);
        this.listView = (ExpandableListView) inflate.findViewById(R.id.listExpan_Juze);
        String[] strArr = {null, " - Первая часть    (Рубʻ аль-хизб)", " - Вторая часть    (Рубʻ аль-хизб)", " - Третья часть    (Рубʻ аль-хизб)", " - Четвертая часть (Рубʻ аль-хизб)", null, " - Первая часть    (Рубʻ аль-хизб)", " - Вторая часть    (Рубʻ аль-хизб)", " - Третья часть    (Рубʻ аль-хизб)", " - Четвертая часть (Рубʻ аль-хизб)"};
        int[] iArr = {R.drawable.hisb_0, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_0, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold};
        ArrayList arrayList = new ArrayList();
        int i2 = 1;
        int i3 = 1;
        while (i2 <= 30) {
            Juze_Group juze_Group = new Juze_Group();
            ArrayList<Juze_Child> arrayList2 = new ArrayList<>();
            int i4 = i3;
            int i5 = 1;
            while (i5 <= 10) {
                Juze_Child juze_Child = new Juze_Child();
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
        this.listView.setAdapter(new JuzeExpandableListAdapter(getActivity(), arrayList));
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

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
    }
}
