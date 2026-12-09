package ing.galgaev.quran.common;

import android.content.Context;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Handler;
import android.view.View;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.ListView;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.FragmentActivity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.download.DownloadInetFile;
import ing.galgaev.quran.intrface.DownloadSteps;
import ing.galgaev.quran.objects.Counter_Obj;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class PlayHadis_Zubri implements DownloadSteps {
    public static final int INFINITY = 99999;
    static final String MP3 = ".mp3";
    static final int MP_MODE_NEXT = 0;
    static final int MP_MODE_REPEAT = 1;
    static final int MP_MODE_TOCH_LV = 2;
    static final int MP_STATE_FIRST = 0;
    static final int MP_STATE_PAUSING = 2;
    static final int MP_STATE_PLAYING = 1;
    static final String PATH_LOCAL = "Hadisi_Navavi/hadis";
    static final String PATH_URL = "http://www.ar-ru.ru/my/40h/hadis";
    BaseAdapter adapter;
    ImageView btPlayPause;
    ImageView btStop;
    private Context ctx;
    private int endWordTime;
    File f1;
    private String fileName;
    String[] hadisArray;
    Uri hadisAudio;
    int hadisNum;
    int kolKuskovHadisa;
    private int lastPosElement;
    ListView lvFrag;
    View mainView;
    MediaPlayer mediaPlayer;
    private int numElementInListPOTOK;
    private int numInListLAST;
    private String pathFile_Mp3;
    ArrayList<Counter_Obj> repeatCounterArray;
    Spinner spinMode;
    Spinner spinQuantity;
    private int startWordTime;
    String vaiQuran;
    private int currentHadis = -1;
    private int counterQuantity = 1;
    int numElementInList = -1;
    private boolean knopkaRabotaet = false;
    private int mPlayerSTATE = 2;
    int mPlayerMODE = 0;
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.common.PlayHadis_Zubri.2
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            PlayHadis_Zubri.this.releaseMP();
        }
    };
    Runnable currentAudioPositionMP = new Runnable() { // from class: ing.galgaev.quran.common.PlayHadis_Zubri.3
        @Override // java.lang.Runnable
        public void run() {
            int currentPosition = PlayHadis_Zubri.this.mediaPlayer.getCurrentPosition();
            Log.d(DB_GBookmarks.LOG_TAG, "тек поз аудио " + currentPosition);
            PlayHadis_Zubri.this.h.postDelayed(PlayHadis_Zubri.this.currentAudioPositionMP, 400L);
            if (PlayHadis_Zubri.this.endWordTime - 200 <= currentPosition) {
                PlayHadis_Zubri.this.odinaRazProzvushal();
                Log.d(DB_GBookmarks.LOG_TAG, "Убираем поток, ставим Паузу");
                PlayHadis_Zubri.this.h.removeCallbacks(PlayHadis_Zubri.this.currentAudioPositionMP);
                PlayHadis_Zubri.this.mediaPlayer.pause();
                PlayHadis_Zubri.this.logicNext();
            }
        }
    };
    int[] adrsHadisNaizustContent = {R.array.hadis_naizust_cont1, R.array.hadis_naizust_cont2, R.array.hadis_naizust_cont3, R.array.hadis_naizust_cont4, R.array.hadis_naizust_cont5, R.array.hadis_naizust_cont6, R.array.hadis_naizust_cont7, R.array.hadis_naizust_cont8, R.array.hadis_naizust_cont9, R.array.hadis_naizust_cont10, R.array.hadis_naizust_cont11, R.array.hadis_naizust_cont12, R.array.hadis_naizust_cont13, R.array.hadis_naizust_cont14, R.array.hadis_naizust_cont15, R.array.hadis_naizust_cont16, R.array.hadis_naizust_cont17, R.array.hadis_naizust_cont18, R.array.hadis_naizust_cont19, R.array.hadis_naizust_cont20, R.array.hadis_naizust_cont21, R.array.hadis_naizust_cont22, R.array.hadis_naizust_cont23, R.array.hadis_naizust_cont24, R.array.hadis_naizust_cont25, R.array.hadis_naizust_cont26, R.array.hadis_naizust_cont27, R.array.hadis_naizust_cont28, R.array.hadis_naizust_cont29, R.array.hadis_naizust_cont30, R.array.hadis_naizust_cont31, R.array.hadis_naizust_cont32, R.array.hadis_naizust_cont33, R.array.hadis_naizust_cont34, R.array.hadis_naizust_cont35, R.array.hadis_naizust_cont36, R.array.hadis_naizust_cont37, R.array.hadis_naizust_cont38, R.array.hadis_naizust_cont39, R.array.hadis_naizust_cont40, R.array.hadis_naizust_cont41, R.array.hadis_naizust_cont42};
    View.OnClickListener onPlayPauseClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayHadis_Zubri.4
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int i = PlayHadis_Zubri.this.mPlayerSTATE;
            if (i == 1) {
                if (PlayHadis_Zubri.this.mediaPlayer != null) {
                    PlayHadis_Zubri.this.mediaPlayer.pause();
                    PlayHadis_Zubri.this.h.removeCallbacks(PlayHadis_Zubri.this.currentAudioPositionMP);
                    PlayHadis_Zubri.this.statePause();
                    return;
                }
                return;
            }
            if (i != 2) {
                return;
            }
            if (PlayHadis_Zubri.this.knopkaRabotaet) {
                PlayHadis_Zubri.this.somePlayNow();
                PlayHadis_Zubri.this.statePlay();
            } else if (PlayHadis_Zubri.this.mPlayerMODE != 2) {
                Toast.makeText(PlayHadis_Zubri.this.ctx, "Ничего не выбрано", 0).show();
            } else {
                Toast.makeText(PlayHadis_Zubri.this.ctx, "Нажмите на текст хадиса", 0).show();
            }
        }
    };
    View.OnClickListener onStopClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayHadis_Zubri.5
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            PlayHadis_Zubri.this.obnulitVseCounter();
            PlayHadis_Zubri.this.adapter.notifyDataSetChanged();
            PlayHadis_Zubri.this.knopkaRabotaet = false;
            if (PlayHadis_Zubri.this.mediaPlayer != null) {
                PlayHadis_Zubri.this.mediaPlayer.pause();
                PlayHadis_Zubri.this.h.removeCallbacks(PlayHadis_Zubri.this.currentAudioPositionMP);
                PlayHadis_Zubri.this.statePause();
            }
        }
    };
    AdapterView.OnItemSelectedListener spinModeListner = new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.common.PlayHadis_Zubri.6
        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
            if (i == 0) {
                PlayHadis_Zubri.this.mPlayerMODE = 0;
            } else if (i == 1) {
                PlayHadis_Zubri.this.mPlayerMODE = 1;
            } else if (i == 2) {
                PlayHadis_Zubri.this.mPlayerMODE = 2;
            }
        }
    };
    int[] counterValues = {1, 3, 5, 10, 25, 99999};
    AdapterView.OnItemSelectedListener spinQuantityListner = new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.common.PlayHadis_Zubri.7
        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
            PlayHadis_Zubri playHadis_Zubri = PlayHadis_Zubri.this;
            playHadis_Zubri.counterQuantity = playHadis_Zubri.counterValues[i];
        }
    };
    Handler h = new Handler();

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onCancelled() {
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onProgress(Long... lArr) {
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onStart() {
    }

    public PlayHadis_Zubri(FragmentActivity fragmentActivity, View view, BaseAdapter baseAdapter, int i, ArrayList<Counter_Obj> arrayList) {
        this.ctx = fragmentActivity;
        this.repeatCounterArray = arrayList;
        this.mainView = view;
        this.lvFrag = (ListView) view.findViewById(R.id.lvMain);
        this.adapter = baseAdapter;
        this.vaiQuran = VaiFolder.getPath_vaiQuran(this.ctx);
        String str = this.vaiQuran;
        if (str != null) {
            File file = new File(str, "Hadisi_Navavi");
            if (!file.exists()) {
                file.mkdirs();
            }
            this.kolKuskovHadisa = arrayList.size();
            Bottoms();
        }
    }

    private boolean hadisAudioFileExist(int i) {
        this.fileName = "hadis" + i + MP3;
        this.pathFile_Mp3 = this.vaiQuran + "Hadisi_Navavi/" + this.fileName;
        File file = new File(this.pathFile_Mp3);
        this.hadisAudio = Uri.fromFile(file);
        return file.exists();
    }

    public void listItemClicked(int i, int i2) {
        this.hadisNum = i;
        this.numElementInList = i2;
        this.knopkaRabotaet = true;
        if (this.mPlayerMODE != 2) {
            uvelichitCounter(i2);
            this.numElementInList = 0;
        }
        if (this.mPlayerMODE == 2) {
            if (this.numInListLAST != i2) {
                obnulitVseCounter();
                this.adapter.notifyDataSetChanged();
            }
            MediaPlayer mediaPlayer = this.mediaPlayer;
            if (mediaPlayer != null && mediaPlayer.isPlaying()) {
                uvelichitCounter(i2);
                statePlay();
            } else {
                uvelichitCounter(i2);
                somePlayNow();
            }
            this.numInListLAST = i2;
        }
    }

    private void download_File(String str, String str2) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            Log.d(DB_GBookmarks.LOG_TAG, "Запускаю AsyncTask для скачивания ");
            DownloadInetFile downloadInetFile = new DownloadInetFile(this.ctx, str, false);
            downloadInetFile.setDownloadListner(this);
            downloadInetFile.execute(str2);
            return;
        }
        Toast.makeText(this.ctx, "Файла " + str + " нет на SD и нет Интернета (скачать)", 1).show();
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onDowloadComplite(final Integer num) {
        if ((num.intValue() == 200) | (num.intValue() == 206)) {
            somePlayNow();
        } else {
            this.h.post(new Runnable() { // from class: ing.galgaev.quran.common.PlayHadis_Zubri.1
                @Override // java.lang.Runnable
                public void run() {
                    Toast.makeText(PlayHadis_Zubri.this.ctx, "Ошибка соединения - " + num, 1).show();
                }
            });
        }
    }

    public void playAudioFile(int i, int i2, String str, String str2, String str3) {
        this.hadisNum = i;
        this.numElementInList = i2;
        coloringListItem(this.numElementInList);
        if (!hadisAudioFileExist(i)) {
            Log.d(DB_GBookmarks.LOG_TAG, "Local " + str);
            download_File(this.pathFile_Mp3, str3);
            statePlay();
            return;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Качать не будем, есть на SD");
        this.hadisArray = this.ctx.getResources().getStringArray(this.adrsHadisNaizustContent[i - 1]);
        if (this.currentHadis != i) {
            Log.d(DB_GBookmarks.LOG_TAG, "Загружаем файл в МР");
            this.mediaPlayer = new MediaPlayer();
            this.mediaPlayer.setAudioStreamType(3);
            try {
                this.mediaPlayer.setDataSource(this.ctx, this.hadisAudio);
                this.mediaPlayer.prepare();
            } catch (IOException e) {
                e.printStackTrace();
            } catch (IllegalArgumentException e2) {
                e2.printStackTrace();
            } catch (IllegalStateException e3) {
                e3.printStackTrace();
            } catch (SecurityException e4) {
                e4.printStackTrace();
            }
        }
        String str4 = this.hadisArray[i2 * 3];
        int indexOf = str4.indexOf("$");
        float parseFloat = Float.parseFloat(str4.substring(0, indexOf));
        this.endWordTime = (int) (Float.parseFloat(str4.substring(indexOf + 1, str4.length())) * 1000.0f);
        this.startWordTime = (int) (parseFloat * 1000.0f);
        this.mediaPlayer.seekTo(this.startWordTime);
        this.mediaPlayer.start();
        this.numElementInListPOTOK = this.numElementInList;
        this.h.post(this.currentAudioPositionMP);
        Log.d(DB_GBookmarks.LOG_TAG, "Тайминги " + str4 + " endWordTime " + this.endWordTime);
        this.currentHadis = i;
        this.mediaPlayer.setOnCompletionListener(this.onCompletionListener);
    }

    public void releaseMP() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.reset();
                this.mediaPlayer.release();
                this.mediaPlayer = null;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void logicNext() {
        if (this.mPlayerMODE == 0) {
            this.numElementInList++;
        }
        somePlayNow();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void somePlayNow() {
        int i;
        int i2 = this.numElementInList;
        if (i2 < this.kolKuskovHadisa) {
            i = this.repeatCounterArray.get(i2).getCounter();
        } else {
            this.numElementInList = 0;
            i = 0;
        }
        String str = PATH_LOCAL + this.hadisNum + MP3;
        String str2 = "http://www.ar-ru.ru/my/40h/hadis" + this.hadisNum + MP3;
        if (i > 0) {
            playAudioFile(this.hadisNum, this.numElementInList, str, str, str2);
            return;
        }
        int i3 = this.mPlayerMODE;
        if (i3 == 2) {
            this.knopkaRabotaet = false;
            statePause();
            return;
        }
        if (i3 != 2) {
            int i4 = 0;
            for (int i5 = this.numElementInList; i5 < this.kolKuskovHadisa; i5++) {
                i4++;
                if (this.repeatCounterArray.get(i5).getCounter() > 0) {
                    playAudioFile(this.hadisNum, i5, str, str, str2);
                    return;
                }
                int i6 = this.kolKuskovHadisa;
                if (i4 == i6) {
                    this.knopkaRabotaet = false;
                    statePause();
                    return;
                } else {
                    if (i5 == i6 - 1) {
                        this.numElementInList = 0;
                        somePlayNow();
                        return;
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void odinaRazProzvushal() {
        if (this.repeatCounterArray.size() == 0) {
            stopAction();
            return;
        }
        int counter = this.repeatCounterArray.get(this.numElementInListPOTOK).getCounter();
        if ((counter < 99999) & (counter > 0)) {
            counter--;
            this.repeatCounterArray.get(this.numElementInListPOTOK).setCounter(counter);
        }
        if (counter < 99999) {
            changeVisualCounter(this.numElementInListPOTOK);
        }
        removeColorListItem(this.numElementInListPOTOK);
    }

    private void stopAction() {
        obnulitVseCounterArray();
        releaseMP();
    }

    private void obnulitVseCounterArray() {
        for (int i = 0; i < this.repeatCounterArray.size(); i++) {
            if (this.repeatCounterArray.get(i).getCounter() > 0) {
                this.repeatCounterArray.get(i).setCounter(0);
            }
        }
    }

    private void uvelichitCounter(int i) {
        this.repeatCounterArray.get(i).setCounter(this.repeatCounterArray.get(i).getCounter() + this.counterQuantity);
        changeVisualCounter(i);
    }

    void coloringListItem(int i) {
        int firstVisiblePosition = i - this.lvFrag.getFirstVisiblePosition();
        int childCount = this.lvFrag.getChildCount();
        if (firstVisiblePosition < 0 || firstVisiblePosition >= childCount) {
            Log.d(DB_GBookmarks.LOG_TAG, "Нужная позиция, вне видимости экрана.");
        } else {
            this.lvFrag.getChildAt(firstVisiblePosition).setBackgroundColor(440361728);
            this.lastPosElement = i;
        }
    }

    void removeColorListItem(int i) {
        int firstVisiblePosition = this.lvFrag.getFirstVisiblePosition();
        int i2 = i - firstVisiblePosition;
        int childCount = this.lvFrag.getChildCount();
        if (i2 < 0 || i2 >= childCount) {
            Log.d(DB_GBookmarks.LOG_TAG, "Нужная позиция, вне видимости экрана.");
            return;
        }
        int i3 = this.lastPosElement - firstVisiblePosition;
        if ((i3 < childCount) && (i3 >= 0)) {
            this.lvFrag.getChildAt(i3).setBackgroundColor(0);
        }
    }

    void changeVisualCounter(int i) {
        int firstVisiblePosition = i - this.lvFrag.getFirstVisiblePosition();
        int childCount = this.lvFrag.getChildCount();
        if (firstVisiblePosition < 0 || firstVisiblePosition >= childCount) {
            Log.w(DB_GBookmarks.LOG_TAG, "Нужная позиция (Visual), вне видимости экрана.");
            return;
        }
        TextView textView = (TextView) this.lvFrag.getChildAt(firstVisiblePosition).findViewById(R.id.tvCounter);
        int counter = this.repeatCounterArray.get(i).getCounter();
        if (counter > 0) {
            textView.setVisibility(0);
            if (counter >= 99999) {
                textView.setText("∞");
                return;
            }
            textView.setText(counter + "");
            return;
        }
        textView.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void obnulitVseCounter() {
        for (int i = 0; i < this.repeatCounterArray.size(); i++) {
            if (this.repeatCounterArray.get(i).getCounter() > 0) {
                this.repeatCounterArray.get(i).setCounter(0);
            }
        }
    }

    private void Bottoms() {
        this.btPlayPause = (ImageView) this.mainView.findViewById(R.id.mp_play_pause);
        this.btPlayPause.setOnClickListener(this.onPlayPauseClickListener);
        this.btStop = (ImageView) this.mainView.findViewById(R.id.mp_stop);
        this.btStop.setOnClickListener(this.onStopClickListener);
        this.spinMode = (Spinner) this.mainView.findViewById(R.id.spinnerMode);
        this.spinQuantity = (Spinner) this.mainView.findViewById(R.id.spinnerQuantity);
        this.spinMode.setOnItemSelectedListener(this.spinModeListner);
        this.spinQuantity.setOnItemSelectedListener(this.spinQuantityListner);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void statePause() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
        this.mPlayerSTATE = 2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void statePlay() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_pause);
        this.mPlayerSTATE = 1;
    }
}
