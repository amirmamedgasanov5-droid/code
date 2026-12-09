package ing.galgaev.quran.download;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.hoiceAyaNumbers;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class Frag_box_Download extends FragmentActivity implements hoiceAyaNumbers, View.OnClickListener {
    QuranAudioDownloadFragment audioChteciFrag;
    OtherDownloadFragment audioOtherFrag;
    Button btAyaPNG;
    Button btKoranAudio;
    Button btOther;
    Button btPagePNG;
    int colorGradient = R.drawable.download_groups_text_bottom_state_pressed;
    int defState = R.drawable.krepost_groups_bottom_states;
    FragmentTransaction fTrans;
    int indxChtec;
    boolean isBezinterval;
    int numMushaf;
    private int otherVersion;
    QuranAyaDownloadFragment pngAyaFrag;
    QuranPageDownloadFragment pngPageFrag;

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.download_box);
        getWindow().setFlags(1024, 1024);
        this.audioChteciFrag = new QuranAudioDownloadFragment();
        this.pngAyaFrag = new QuranAyaDownloadFragment();
        this.pngPageFrag = new QuranPageDownloadFragment();
        this.audioOtherFrag = new OtherDownloadFragment();
        this.btKoranAudio = (Button) findViewById(R.id.btnAudio);
        this.btKoranAudio.setOnClickListener(this);
        this.btAyaPNG = (Button) findViewById(R.id.btnPngAya);
        this.btAyaPNG.setOnClickListener(this);
        this.btPagePNG = (Button) findViewById(R.id.btnPngPage);
        this.btPagePNG.setOnClickListener(this);
        this.btOther = (Button) findViewById(R.id.btnOtherAudio);
        this.btOther.setOnClickListener(this);
        Intent intent = getIntent();
        int intExtra = intent.getIntExtra("openFrag", 1);
        this.isBezinterval = intent.getBooleanExtra(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, false);
        this.indxChtec = intent.getIntExtra("indxChtec", -1);
        this.numMushaf = intent.getIntExtra(PNG_Paper_Service.MUSHAF_EXTRA, -1);
        this.otherVersion = intent.getIntExtra("version", -1);
        showFirstFrag(intExtra);
    }

    private void showFirstFrag(int i) {
        this.fTrans = getSupportFragmentManager().beginTransaction();
        if (i == 1) {
            selectedState(this.btKoranAudio);
            if (this.indxChtec != -1) {
                Log.d(DB_GBookmarks.LOG_TAG, "indxChtec ОТПрАВИЛ");
                Bundle bundle = new Bundle();
                bundle.putBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, this.isBezinterval);
                bundle.putInt("indxChtec", this.indxChtec);
                this.audioChteciFrag.setArguments(bundle);
            }
            this.fTrans.replace(R.id.frgmCont, this.audioChteciFrag);
        } else if (i == 2) {
            selectedState(this.btAyaPNG);
            this.fTrans.replace(R.id.frgmCont, this.pngAyaFrag);
        } else if (i == 3) {
            selectedState(this.btPagePNG);
            if (this.numMushaf != -1) {
                Log.d(DB_GBookmarks.LOG_TAG, "mushaf ОТПрАВИЛ");
                Bundle bundle2 = new Bundle();
                bundle2.putInt(PNG_Paper_Service.MUSHAF_EXTRA, this.numMushaf);
                this.pngPageFrag.setArguments(bundle2);
            }
            this.fTrans.replace(R.id.frgmCont, this.pngPageFrag);
        } else if (i == 4) {
            selectedState(this.btOther);
            if (this.otherVersion != -1) {
                Log.d(DB_GBookmarks.LOG_TAG, "остальное ОТПрАВИЛ " + this.otherVersion);
                Bundle bundle3 = new Bundle();
                bundle3.putInt("version", this.otherVersion);
                this.audioOtherFrag.setArguments(bundle3);
            }
            this.fTrans.replace(R.id.frgmCont, this.audioOtherFrag);
        }
        this.fTrans.commit();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.fTrans = getSupportFragmentManager().beginTransaction();
        switch (view.getId()) {
            case R.id.btnAudio /* 2131296360 */:
                selectedState(this.btKoranAudio);
                this.fTrans.replace(R.id.frgmCont, this.audioChteciFrag);
                break;
            case R.id.btnOtherAudio /* 2131296371 */:
                selectedState(this.btOther);
                this.fTrans.replace(R.id.frgmCont, this.audioOtherFrag);
                break;
            case R.id.btnPngAya /* 2131296374 */:
                selectedState(this.btAyaPNG);
                this.fTrans.replace(R.id.frgmCont, this.pngAyaFrag);
                break;
            case R.id.btnPngPage /* 2131296375 */:
                selectedState(this.btPagePNG);
                this.fTrans.replace(R.id.frgmCont, this.pngPageFrag);
                break;
        }
        this.fTrans.commit();
    }

    private void selectedState(Button button) {
        styleRESET();
        button.setBackgroundResource(this.colorGradient);
    }

    private void styleRESET() {
        this.btKoranAudio.setBackgroundResource(this.defState);
        this.btAyaPNG.setBackgroundResource(this.defState);
        this.btPagePNG.setBackgroundResource(this.defState);
        this.btOther.setBackgroundResource(this.defState);
    }

    @Override // ing.galgaev.quran.intrface.hoiceAyaNumbers
    public void suraNumsInterface(ArrayList<Integer> arrayList) {
        QuranAudioDownloadFragment quranAudioDownloadFragment = this.audioChteciFrag;
        if (quranAudioDownloadFragment != null) {
            quranAudioDownloadFragment.selectedSurs(arrayList);
        }
    }
}
