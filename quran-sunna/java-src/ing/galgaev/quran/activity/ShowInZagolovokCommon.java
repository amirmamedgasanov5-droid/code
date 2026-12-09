package ing.galgaev.quran.activity;

import android.content.Intent;
import android.os.Bundle;
import android.text.Html;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.PrefStarsCommon;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.fragments.Infa_Common_Fragment;

/* loaded from: classes.dex */
public class ShowInZagolovokCommon extends AppCompatActivity implements View.OnClickListener {
    String[] masShare;
    int nomerStranici;
    String prishol_Ot;
    private String[] razdel;
    private String[] razdel_Names;
    TextView tv_fullName;
    String zagolovok;

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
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
        this.razdel = intent.getStringArrayExtra(PrefFastFonts.TITLES_SHORT);
        this.razdel_Names = intent.getStringArrayExtra(PrefFastFonts.TITLES_FULL);
        this.zagolovok = intent.getStringExtra(Infa_Common_Fragment.ZAGOLOVOK);
        this.nomerStranici = intent.getIntExtra("nomerStranici", 0);
        this.masShare = intent.getStringArrayExtra("shara");
        this.tv_fullName.setText(Html.fromHtml(this.zagolovok));
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Intent intent = new Intent();
        switch (view.getId()) {
            case R.id.bt_choose_fon /* 2131296346 */:
                intent.setClass(this, PrefFastBack.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, this.prishol_Ot);
                startActivity(intent);
                break;
            case R.id.bt_choose_pref_text /* 2131296347 */:
                intent.setClass(this, PrefFastFonts.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, this.prishol_Ot);
                intent.putExtra(PrefFastFonts.TITLES_SHORT, this.razdel);
                intent.putExtra(PrefFastFonts.TITLES_FULL, this.razdel_Names);
                startActivity(intent);
                break;
            case R.id.bt_cont_share /* 2131296350 */:
                String[] strArr = this.masShare;
                SharingCommon.share(this, strArr[0], strArr[1], strArr[2]);
                break;
            case R.id.bt_pref_star /* 2131296353 */:
                new PrefStarsCommon(this, this.prishol_Ot).addOrRemoveStar(this.nomerStranici);
                break;
        }
        finish();
    }
}
