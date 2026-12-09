package ing.galgaev.quran.activity;

import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Typeface;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.os.Bundle;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.view.Display;
import android.view.View;
import android.view.WindowManager;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.viewpager.widget.ViewPager;
import com.ToxicBakery.viewpager.transforms.BackgroundToForegroundTransformer;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.ShowWordsPageObjAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.database.DB_Corpus;
import ing.galgaev.quran.database.DB_Doshlorg;
import ing.galgaev.quran.database.DB_Local_Timings;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.saview.SaViewPager;
import ing.galgaev.quran.saview.VaiToast;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class ShowOtherWords extends AppCompatActivity implements View.OnClickListener {
    static final String ARRAY = "array";
    static final String MP3 = ".mp3";
    static final String PACKAGE = "ing.galgaev.quran";
    private static final int REQUEST_EXTERNAL_STORAGE_RESULT = 3;
    public static final String RES_WORDS = DialogMushaf.Mushaf.QW_WORDS.key;
    public static final String RES_WORDS_RU = DialogMushaf.Mushaf.QW_WORDS_TRANS.key;
    public static final String UNDERSCORE = "_";
    static final String URL_START = "https://www.quran.ink/oaz/words/";
    static final String URL_START_VER2 = "http://s757007813.onlinehome.us/audio/wbw/ver2/";
    String[] ayaWords;
    List<String> ayaWordsRU;
    DB_Doshlorg db;
    DB_Local_Timings dbWords;
    DB_Corpus db_corpus;
    private SaViewPager mViewPager;
    MediaPlayer mediaPlayer;
    Map<String, String> nmFile;
    private int nomerAya;
    private int nomerSlova;
    private int nomerSuri;
    int page;
    private ShowWordsPageObjAdapter pageAdapter;
    Resources res;
    private SharedPreferences sPref;
    private HorizontalScrollView titleScroll;
    private TextView tv_arab_all;
    Map<String, String> wRoot;
    boolean isSecondVer = true;
    ViewPager.OnPageChangeListener pageListner = new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.ShowOtherWords.4
        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageScrollStateChanged(int i) {
        }

        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageScrolled(int i, float f, int i2) {
        }

        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageSelected(int i) {
            ShowOtherWords.this.setTitleAyaText(i);
        }
    };

    private void activityWindowParams() {
        float f;
        float f2;
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        int i = point.x;
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.transparent));
        }
        getWindow().setFlags(2, 2);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        if (isLandScape()) {
            f = i;
            f2 = 0.8f;
        } else {
            f = i;
            f2 = 0.9f;
        }
        attributes.height = -2;
        attributes.width = (int) (f * f2);
        attributes.alpha = 1.0f;
        attributes.dimAmount = 0.5f;
        getWindow().setAttributes(attributes);
        setFinishOnTouchOutside(true);
    }

    public boolean isLandScape() {
        int rotation = ((WindowManager) getSystemService("window")).getDefaultDisplay().getRotation();
        return rotation == 1 || rotation == 3;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        activityWindowParams();
        setContentView(R.layout.show_other_zubri_pager);
        Intent intent = getIntent();
        this.nomerSuri = intent.getIntExtra("nomerSuri", 1);
        this.nomerAya = intent.getIntExtra("nomerAya", 1);
        this.nomerSlova = intent.getIntExtra("nomerSlova", 1);
        try {
            this.nomerSuri = Integer.parseInt(intent.getData().getQueryParameter("sura"));
            this.nomerAya = Integer.parseInt(intent.getData().getQueryParameter("aya"));
            this.nomerSlova = Integer.parseInt(intent.getData().getQueryParameter("kalyam"));
        } catch (NullPointerException e) {
            Log.d(DB_GBookmarks.LOG_TAG, "Ошибка: intent.getData().getQueryParameter  - NullPointerException " + e.getMessage());
        }
        Log.d(DB_GBookmarks.LOG_TAG, "nomerSuri " + this.nomerSuri + " nomerAya  " + this.nomerAya + " nomerSlova " + this.nomerSlova);
        openDB();
        this.titleScroll = (HorizontalScrollView) findViewById(R.id.hscrollUP);
        this.tv_arab_all = (TextView) findViewById(R.id.tv_Q_aya_all);
        this.tv_arab_all.setTypeface(Typeface.createFromAsset(getAssets(), "fonts/Quran_1.ttf"));
        this.tv_arab_all.setMovementMethod(LinkMovementMethod.getInstance());
        this.res = getResources();
        this.mViewPager = (SaViewPager) findViewById(R.id.saPager);
        setContentWords();
        this.mViewPager.setPageTransformer(true, new BackgroundToForegroundTransformer());
        this.mViewPager.addOnPageChangeListener(this.pageListner);
        ((ImageView) findViewById(R.id.mp_play)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.aya_previous)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.aya_next)).setOnClickListener(this);
        ImageView imageView = (ImageView) findViewById(R.id.mp_play_ver2);
        if (((this.nomerSuri >= 103) | (this.nomerSuri == 1) | (this.nomerSuri == 94) | (this.nomerSuri == 95) | (this.nomerSuri == 97)) && this.nomerSuri != 104) {
            imageView.setOnClickListener(this);
        } else {
            imageView.setVisibility(8);
        }
        this.sPref = getSharedPreferences(getPackageName() + "_preferences", 0);
    }

    private void setContentWords() {
        this.ayaWordsRU = this.dbWords.getDoshSuraAyaArray(this.nomerSuri, this.nomerAya, DB_Local_Timings.DB_TABLE_RU, DB_Local_Timings.COLUMN_RU);
        Log.d(DB_GBookmarks.LOG_TAG, "Длинна рус слов " + this.ayaWordsRU.size());
        this.ayaWords = this.res.getStringArray(this.res.getIdentifier(RES_WORDS + this.nomerSuri + "_" + this.nomerAya, "array", "ing.galgaev.quran"));
        this.pageAdapter = new ShowWordsPageObjAdapter(this, this.ayaWords, this.ayaWordsRU, this.db, this.db_corpus, this.db_corpus.getGrammarAyaArray(this.nomerSuri, this.nomerAya));
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(reversePage(this.nomerSlova));
        setTitleAyaText(reversePage(this.nomerSlova));
        this.titleScroll.postDelayed(new Runnable() { // from class: ing.galgaev.quran.activity.ShowOtherWords.1
            @Override // java.lang.Runnable
            public void run() {
                int width = ShowOtherWords.this.tv_arab_all.getWidth();
                ShowOtherWords.this.titleScroll.smoothScrollBy(width - ((int) (width * ((ShowOtherWords.this.nomerSlova + 6) / ShowOtherWords.this.ayaWords.length))), 0);
            }
        }, 1000L);
    }

    void setTitleAyaText(int i) {
        this.tv_arab_all.setText(collectAyaSpan(i));
    }

    public SpannableStringBuilder collectAyaSpan(int i) {
        int reversePage = reversePage(i);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        int i2 = 0;
        while (true) {
            String[] strArr = this.ayaWords;
            if (i2 >= strArr.length) {
                return spannableStringBuilder;
            }
            SpannableString spannableString = new SpannableString(strArr[i2]);
            if (i2 == reversePage) {
                spannableString.setSpan(new VaiSpan(i2, -16711936), 0, this.ayaWords[i2].length(), 33);
            } else {
                spannableString.setSpan(new VaiSpan(i2, -1), 0, this.ayaWords[i2].length(), 33);
            }
            spannableStringBuilder.append((CharSequence) spannableString);
            spannableStringBuilder.append((CharSequence) UtilsTime.PROBEL);
            i2++;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int reversePage(int i) {
        return ((i - this.ayaWords.length) * (-1)) - 1;
    }

    private class VaiSpan extends ClickableSpan {
        int color;
        int pos;

        public VaiSpan(int i, int i2) {
            this.pos = i;
            this.color = i2;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            ShowOtherWords.this.mViewPager.setCurrentItem(ShowOtherWords.this.reversePage(this.pos));
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            super.updateDrawState(textPaint);
            textPaint.setUnderlineText(false);
            textPaint.setColor(this.color);
        }
    }

    void play(int i) {
        if (((MyApp) getApplication()).listMiX != null) {
            ((MyApp) getApplication()).listMiX.playAudio(i + 1);
        }
        finish();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i == 3) {
            if (iArr[0] == 0) {
                play(this.page);
                return;
            } else {
                Toast.makeText(getApplicationContext(), "Нет разрешения на сохранение файла, Аудио не может быть загружено", 0).show();
                return;
            }
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.page = this.mViewPager.getCurrentItem();
        switch (view.getId()) {
            case R.id.aya_next /* 2131296331 */:
                setAyaNum(this.nomerAya + 1);
                break;
            case R.id.aya_previous /* 2131296332 */:
                setAyaNum(this.nomerAya - 1);
                break;
            case R.id.mp_play /* 2131296735 */:
                this.isSecondVer = false;
                startMediaPlayer();
                break;
            case R.id.mp_play_ver2 /* 2131296738 */:
                this.isSecondVer = true;
                startMediaPlayer();
                break;
        }
    }

    private void setAyaNum(int i) {
        if (i > KoranResInst.getInstance(this).getKol_aya_v_surah()[this.nomerSuri - 1] || i < 1) {
            return;
        }
        this.nomerAya = i;
        this.nomerSlova = 0;
        setContentWords();
    }

    private void startMediaPlayer() {
        String sb;
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            if (this.mediaPlayer == null) {
                this.mediaPlayer = new MediaPlayer();
                try {
                    if (this.isSecondVer) {
                        sb = URL_START_VER2 + this.nomerSuri + "_" + this.nomerAya + "_" + reversePage(this.mViewPager.getCurrentItem());
                    } else {
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(URL_START);
                        sb2.append(this.nmFile.get(this.nomerSuri + "_" + this.nomerAya + "_" + reversePage(this.mViewPager.getCurrentItem() - 1)));
                        sb = sb2.toString();
                    }
                    Log.d(DB_GBookmarks.LOG_TAG, this.nomerSuri + "_" + this.nomerAya + "_" + reversePage(this.mViewPager.getCurrentItem()));
                    MediaPlayer mediaPlayer = this.mediaPlayer;
                    StringBuilder sb3 = new StringBuilder();
                    sb3.append(sb);
                    sb3.append(MP3);
                    mediaPlayer.setDataSource(sb3.toString());
                    this.mediaPlayer.setAudioStreamType(3);
                    Log.d(DB_GBookmarks.LOG_TAG, "prepareAsync");
                    this.mediaPlayer.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: ing.galgaev.quran.activity.ShowOtherWords.2
                        @Override // android.media.MediaPlayer.OnPreparedListener
                        public void onPrepared(MediaPlayer mediaPlayer2) {
                            ShowOtherWords.this.mediaPlayer.start();
                        }
                    });
                    this.mediaPlayer.prepareAsync();
                    this.mediaPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.activity.ShowOtherWords.3
                        @Override // android.media.MediaPlayer.OnCompletionListener
                        public void onCompletion(MediaPlayer mediaPlayer2) {
                            ShowOtherWords.this.mediaPlayer.reset();
                            ShowOtherWords.this.mediaPlayer.release();
                            ShowOtherWords.this.mediaPlayer = null;
                        }
                    });
                    return;
                } catch (IOException e) {
                    e.printStackTrace();
                    this.mediaPlayer = null;
                    return;
                }
            }
            return;
        }
        new VaiToast(this, "Включите Интернет", 80, 100);
    }

    private void bookmarkShow() {
        Intent intent = new Intent();
        intent.setClass(this, BookmarkDlg_Activity.class);
        intent.putExtra("nomerSuri", this.nomerSuri);
        intent.putExtra("nomerAya", this.nomerAya + 1);
        startActivity(intent);
        finish();
    }

    private void openDB() {
        this.db = new DB_Doshlorg(this);
        this.dbWords = new DB_Local_Timings(this);
        this.db_corpus = new DB_Corpus(this);
        this.db.checkAndOpen();
        this.dbWords.checkAndOpen();
        this.db_corpus.checkAndOpen();
        this.nmFile = this.dbWords.getDoshSuraArray(this.nomerSuri, DB_Local_Timings.DB_TABLE_DOSH_OAZ, DB_Local_Timings.COLUMN_OAZ);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        this.dbWords.close();
        this.db.close();
        this.db_corpus.close();
        super.onDestroy();
    }
}
