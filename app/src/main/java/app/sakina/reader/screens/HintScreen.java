package app.sakina.reader.screens;

import android.content.Intent;
import android.os.Bundle;
import android.widget.ListAdapter;
import android.widget.ListView;
import androidx.appcompat.app.AppCompatActivity;
import app.sakina.reader.R;
import app.sakina.reader.adapters.HintAdapterList;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;

public class HintScreen extends AppCompatActivity {
    int nomerAyaInt;
    int nomerSuriInt;

    @Override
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
            AppLog.d("myTags", "Ошибка: getQueryParameter  - NullPointerException " + e.getMessage());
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
        AppLog.d(BookmarksDb.LOG_TAG, "sendAyaAdapter " + i);
        AppLog.d(BookmarksDb.LOG_TAG, "goToInList " + i3);
        listView.setAdapter((ListAdapter) new HintAdapterList(this, this.nomerSuriInt, i));
        listView.setSelection(i3);
    }
}
