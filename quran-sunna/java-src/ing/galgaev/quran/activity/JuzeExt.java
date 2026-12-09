package ing.galgaev.quran.activity;

import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.View;
import android.widget.ExpandableListView;
import androidx.fragment.app.FragmentActivity;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.JuzeExpandableListAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.Juze_Child;
import ing.galgaev.quran.objects.Juze_Group;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class JuzeExt extends FragmentActivity {
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() { // from class: ing.galgaev.quran.activity.JuzeExt.1
        @Override // android.widget.ExpandableListView.OnChildClickListener
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            int identifier;
            if ((i2 == 0) | (i2 == 5)) {
                int i3 = i2 == 5 ? 2 : 1;
                identifier = JuzeExt.this.getResources().getIdentifier("hisb_" + ((i * 2) + i3), "array", "ing.galgaev.quran");
            } else {
                if (i2 >= 5) {
                    i2--;
                }
                identifier = JuzeExt.this.getResources().getIdentifier("rub_" + ((i * 8) + i2), "array", "ing.galgaev.quran");
            }
            int[] intArray = JuzeExt.this.getResources().getIntArray(identifier);
            Log.d(DB_GBookmarks.LOG_TAG, "nomerSuri = " + intArray[0] + " nomerAya = " + intArray[1]);
            if (((MyApp) JuzeExt.this.getApplication()).listMiX != null) {
                ((MyApp) JuzeExt.this.getApplication()).listMiX.someEvent(intArray[0], intArray[1]);
            } else {
                Intent intent = new Intent();
                intent.setClass(JuzeExt.this.getBaseContext(), Q_ListMiX.class);
                intent.putExtra("nomerSuri", intArray[0]);
                intent.putExtra("nomerAya", intArray[1] - 1);
                JuzeExt.this.startActivity(intent);
            }
            JuzeExt.this.finish();
            return false;
        }
    };
    ExpandableListView listView;

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.juze_list_expandable);
        int intExtra = getIntent().getIntExtra("pos", 0);
        this.listView = (ExpandableListView) findViewById(R.id.listExpan_Juze);
        int i = 10;
        int i2 = 1;
        String[] strArr = {null, " - Первая часть    (Рубʻ аль-хизб)", " - Вторая часть    (Рубʻ аль-хизб)", " - Третья часть    (Рубʻ аль-хизб)", " - Четвертая часть (Рубʻ аль-хизб)", null, " - Первая часть    (Рубʻ аль-хизб)", " - Вторая часть    (Рубʻ аль-хизб)", " - Третья часть    (Рубʻ аль-хизб)", " - Четвертая часть (Рубʻ аль-хизб)"};
        int[] iArr = {R.drawable.hisb_0, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_0, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold, R.drawable.hisb_bold};
        ArrayList arrayList = new ArrayList();
        int i3 = 1;
        int i4 = 1;
        while (i3 <= 30) {
            Juze_Group juze_Group = new Juze_Group();
            ArrayList<Juze_Child> arrayList2 = new ArrayList<>();
            int i5 = i4;
            int i6 = 1;
            while (i6 <= i) {
                Juze_Child juze_Child = new Juze_Child();
                if ((i6 == i2) || (i6 == 6)) {
                    if (i6 == i2) {
                        juze_Child.setJuzeName("Хизб 1 (" + i5 + ")");
                    }
                    if (i6 == 6) {
                        juze_Child.setJuzeName("Хизб 2 (" + i5 + ")");
                    }
                    i5++;
                } else {
                    juze_Child.setJuzeName(strArr[i6 - 1]);
                }
                juze_Child.setImage(iArr[i6 - 1]);
                arrayList2.add(juze_Child);
                juze_Group.setSpisokChildov(arrayList2);
                i6++;
                i = 10;
                i2 = 1;
            }
            arrayList.add(juze_Group);
            i3++;
            i4 = i5;
            i = 10;
            i2 = 1;
        }
        this.listView.setAdapter(new JuzeExpandableListAdapter(this, arrayList));
        if (intExtra >= 0) {
            this.listView.setSelection(intExtra);
            this.listView.expandGroup(intExtra);
        }
        this.listView.setOnChildClickListener(this.childClick);
        this.listView.setGroupIndicator(null);
        this.listView.setDivider(new GradientDrawable(GradientDrawable.Orientation.RIGHT_LEFT, new int[]{0, -421070336, 0}));
        this.listView.setDividerHeight(1);
        this.listView.setChildDivider(new GradientDrawable(GradientDrawable.Orientation.RIGHT_LEFT, new int[]{0, 620756992, 0}));
    }
}
