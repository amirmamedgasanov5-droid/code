package ing.galgaev.quran.activity;

import android.content.Intent;
import android.os.Bundle;
import android.widget.ListAdapter;
import android.widget.ListView;
import androidx.appcompat.app.AppCompatActivity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.HintAdapterLv;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class Hint extends AppCompatActivity {
    int nomerAyaInt;
    int nomerSuriInt;

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        int i;
        super.onCreate(bundle);
        requestWindowFeature(1);
        getWindow().setFlags(1024, 1024);
        setContentView(R.layout.hint_lv);
        Intent intent = getIntent();
        try {
            this.nomerSuriInt = Integer.parseInt(intent.getData().getQueryParameter("sura"));
            this.nomerAyaInt = Integer.parseInt(intent.getData().getQueryParameter("aya")) - 1;
        } catch (NullPointerException e) {
            e.printStackTrace();
            Log.d("myTags", "Ошибка: getQueryParameter  - NullPointerException " + e.getMessage());
        }
        ListView listView = (ListView) findViewById(R.id.lv_hint);
        int i2 = this.nomerAyaInt;
        int i3 = 4;
        if (i2 > 4) {
            i = i2 - 4;
        } else {
            i3 = i2;
            i = 0;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "sendAyaAdapter " + i);
        Log.d(DB_GBookmarks.LOG_TAG, "goToInList " + i3);
        listView.setAdapter((ListAdapter) new HintAdapterLv(this, this.nomerSuriInt, i));
        listView.setSelection(i3);
    }
}
