package app.sakina.reader.network;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.contracts.AyahChoiceListener;
import app.sakina.reader.services.PageImageService;
import java.util.ArrayList;

public class DownloadBoxFragment extends FragmentActivity implements AyahChoiceListener, View.OnClickListener {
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
    QuranAyahDownloadFragment pngAyaFrag;
    QuranPageDownloadFragment pngPageFrag;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.ui_561);
        getWindow().setFlags(1024, 1024);
        this.audioChteciFrag = new QuranAudioDownloadFragment();
        this.pngAyaFrag = new QuranAyahDownloadFragment();
        this.pngPageFrag = new QuranPageDownloadFragment();
        this.audioOtherFrag = new OtherDownloadFragment();
        this.btKoranAudio = (Button) findViewById(R.id.w_7f0);
        this.btKoranAudio.setOnClickListener(this);
        this.btAyaPNG = (Button) findViewById(R.id.w_746);
        this.btAyaPNG.setOnClickListener(this);
        this.btPagePNG = (Button) findViewById(R.id.w_72e);
        this.btPagePNG.setOnClickListener(this);
        this.btOther = (Button) findViewById(R.id.w_601);
        this.btOther.setOnClickListener(this);
        Intent intent = getIntent();
        int intExtra = intent.getIntExtra("openFrag", 1);
        this.isBezinterval = intent.getBooleanExtra(AudioDialogActivity.IS_BEZiNTERVAL_MODE, false);
        this.indxChtec = intent.getIntExtra("indxChtec", -1);
        this.numMushaf = intent.getIntExtra(PageImageService.MUSHAF_EXTRA, -1);
        this.otherVersion = intent.getIntExtra("version", -1);
        showFirstFrag(intExtra);
    }

    private void showFirstFrag(int i) {
        this.fTrans = getSupportFragmentManager().beginTransaction();
        if (i == 1) {
            selectedState(this.btKoranAudio);
            if (this.indxChtec != -1) {
                AppLog.d(BookmarksDb.LOG_TAG, "indxChtec ОТПрАВИЛ");
                Bundle bundle = new Bundle();
                bundle.putBoolean(AudioDialogActivity.IS_BEZiNTERVAL_MODE, this.isBezinterval);
                bundle.putInt("indxChtec", this.indxChtec);
                this.audioChteciFrag.setArguments(bundle);
            }
            this.fTrans.replace(R.id.w_6b0, this.audioChteciFrag);
        } else if (i == 2) {
            selectedState(this.btAyaPNG);
            this.fTrans.replace(R.id.w_6b0, this.pngAyaFrag);
        } else if (i == 3) {
            selectedState(this.btPagePNG);
            if (this.numMushaf != -1) {
                AppLog.d(BookmarksDb.LOG_TAG, "mushaf ОТПрАВИЛ");
                Bundle bundle2 = new Bundle();
                bundle2.putInt(PageImageService.MUSHAF_EXTRA, this.numMushaf);
                this.pngPageFrag.setArguments(bundle2);
            }
            this.fTrans.replace(R.id.w_6b0, this.pngPageFrag);
        } else if (i == 4) {
            selectedState(this.btOther);
            if (this.otherVersion != -1) {
                AppLog.d(BookmarksDb.LOG_TAG, "остальное ОТПрАВИЛ " + this.otherVersion);
                Bundle bundle3 = new Bundle();
                bundle3.putInt("version", this.otherVersion);
                this.audioOtherFrag.setArguments(bundle3);
            }
            this.fTrans.replace(R.id.w_6b0, this.audioOtherFrag);
        }
        this.fTrans.commit();
    }

    @Override
    public void onClick(View view) {
        this.fTrans = getSupportFragmentManager().beginTransaction();
        switch (view.getId()) {
            case R.id.w_7f0 /* 2131296360 */:
                selectedState(this.btKoranAudio);
                this.fTrans.replace(R.id.w_6b0, this.audioChteciFrag);
                break;
            case R.id.w_601 /* 2131296371 */:
                selectedState(this.btOther);
                this.fTrans.replace(R.id.w_6b0, this.audioOtherFrag);
                break;
            case R.id.w_746 /* 2131296374 */:
                selectedState(this.btAyaPNG);
                this.fTrans.replace(R.id.w_6b0, this.pngAyaFrag);
                break;
            case R.id.w_72e /* 2131296375 */:
                selectedState(this.btPagePNG);
                this.fTrans.replace(R.id.w_6b0, this.pngPageFrag);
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

    @Override
    public void suraNumsInterface(ArrayList<Integer> arrayList) {
        QuranAudioDownloadFragment quranAudioDownloadFragment = this.audioChteciFrag;
        if (quranAudioDownloadFragment != null) {
            quranAudioDownloadFragment.selectedSurs(arrayList);
        }
    }
}
