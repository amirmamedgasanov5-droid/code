package app.sakina.reader.screens;

import android.content.Intent;
import android.os.Bundle;
import android.text.Html;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import app.sakina.reader.R;
import app.sakina.reader.core.PreferenceFavoritesCommon;
import app.sakina.reader.core.SharingCommon;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.fragments.InfoFragment;

public class TitleBarHelper extends AppCompatActivity implements View.OnClickListener {
    String[] masShare;
    int nomerStranici;
    String prishol_Ot;
    private String[] razdel;
    private String[] razdel_Names;
    TextView tv_fullName;
    String zagolovok;

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        setContentView(R.layout.common_show_other_in_zagolovok);
        ((ImageView) findViewById(R.id.bt_cont_share)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.bt_choose_fon)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.bt_choose_pref_text)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.bt_pref_star)).setOnClickListener(this);
        this.tv_fullName = (TextView) findViewById(R.id.tv_full_name);
        Intent intent = getIntent();
        this.prishol_Ot = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        this.razdel = intent.getStringArrayExtra(QuickFontsActivity.TITLES_SHORT);
        this.razdel_Names = intent.getStringArrayExtra(QuickFontsActivity.TITLES_FULL);
        this.zagolovok = intent.getStringExtra(InfoFragment.ZAGOLOVOK);
        this.nomerStranici = intent.getIntExtra("nomerStranici", 0);
        this.masShare = intent.getStringArrayExtra("shara");
        this.tv_fullName.setText(Html.fromHtml(this.zagolovok));
    }

    @Override
    public void onClick(View view) {
        Intent intent = new Intent();
        switch (view.getId()) {
            case R.id.bt_choose_fon /* 2131296346 */:
                intent.setClass(this, QuickBackgroundActivity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, this.prishol_Ot);
                startActivity(intent);
                break;
            case R.id.bt_choose_pref_text /* 2131296347 */:
                intent.setClass(this, QuickFontsActivity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, this.prishol_Ot);
                intent.putExtra(QuickFontsActivity.TITLES_SHORT, this.razdel);
                intent.putExtra(QuickFontsActivity.TITLES_FULL, this.razdel_Names);
                startActivity(intent);
                break;
            case R.id.bt_cont_share /* 2131296350 */:
                String[] strArr = this.masShare;
                SharingCommon.share(this, strArr[0], strArr[1], strArr[2]);
                break;
            case R.id.bt_pref_star /* 2131296353 */:
                new PreferenceFavoritesCommon(this, this.prishol_Ot).addOrRemoveStar(this.nomerStranici);
                break;
        }
        finish();
    }
}
