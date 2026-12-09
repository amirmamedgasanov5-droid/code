package ing.galgaev.quran.common;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.media.projection.MediaProjectionManager;
import android.net.Uri;
import android.os.Build;
import android.os.IBinder;
import android.util.DisplayMetrics;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import ing.galgaev.quran.Q_VisualAya;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.dialog.DialogSoundVolume;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.service.Quran_Audio_Service;
import ing.galgaev.quran.service.RecordService;

/* loaded from: classes.dex */
public class PlayQuran_Visual {
    private static final int AUDIO_REQUEST = 103;
    public static final String QURAN_VISUAL_PLAYER_PREF = "pref_Quran_VisualPlayer";
    private static final int RECORD_REQUEST = 101;
    private static final int STORAGE_REQUEST = 102;
    BroadcastReceiver br;
    ImageView btBack;
    ImageView btNext;
    ImageView btPlayPause;
    ImageView btRecord;
    ImageView btSettings;
    ImageView btStop;
    String chtecKorana_adr;
    private Context ctx;
    Intent intentBind;
    private boolean isNiceReadRolik;
    private boolean isRootClassDestroyed;
    LinearLayout loading_panel;
    Q_VisualAya.Content mContentScrollView;
    ProgressBar myProgressBar;
    Quran_Audio_Service playerService;
    LinearLayout player_panel;
    private int posAya;
    private int posSura;
    private MediaProjectionManager projectionManager;
    private RecordService recordService;
    Q_VisualAya rootClass;
    ServiceConnection sConn;
    SharedPreferences sPref;
    private int stopLastAyaRolik;
    TextView tvStatus;
    final String LOG = DB_GBookmarks.LOG_TAG;
    public int mediaPlayerState = 0;
    public final int MP_STATE_NOTSTARTER = 0;
    public final int MP_STATE_PLAYING = 1;
    public final int MP_STATE_PAUSING = 2;
    public final int MP_STATE_PREPARING = 3;
    boolean isBoundPlayService = false;
    private ServiceConnection connectionRec = new ServiceConnection() { // from class: ing.galgaev.quran.common.PlayQuran_Visual.2
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            DisplayMetrics displayMetrics = new DisplayMetrics();
            ((Activity) PlayQuran_Visual.this.ctx).getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
            PlayQuran_Visual.this.recordService = ((RecordService.RecordBinder) iBinder).getRecordService();
            PlayQuran_Visual.this.recordService.setConfig(displayMetrics.widthPixels, displayMetrics.heightPixels, displayMetrics.densityDpi);
            PlayQuran_Visual.this.btRecord.setImageResource(PlayQuran_Visual.this.recordService.isRunning() ? R.drawable.ic_mp_record_red_24dp : R.drawable.ic_mp_record_white_24dp);
            Log.d(DB_GBookmarks.LOG_TAG, "∟∟ Record Service Connected");
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            Log.d(DB_GBookmarks.LOG_TAG, "∟∟ Record Service Disonnected");
        }
    };
    View.OnClickListener onPlayerPanelClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual.4
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Log.d(DB_GBookmarks.LOG_TAG, "Состояние проигрывателя " + PlayQuran_Visual.this.mediaPlayerState);
            switch (view.getId()) {
                case R.id.mp_back /* 2131296724 */:
                    PlayQuran_Visual.this.setPlayerNewState(5);
                    break;
                case R.id.mp_next /* 2131296734 */:
                    PlayQuran_Visual.this.setPlayerNewState(4);
                    break;
                case R.id.mp_play_pause /* 2131296736 */:
                    if (PlayQuran_Visual.this.mediaPlayerState != 0) {
                        PlayQuran_Visual.this.setPlayerNewState(7);
                        break;
                    } else {
                        if (!PlayQuran_Visual.this.isBoundPlayService) {
                            PlayQuran_Visual.this.broadcast_Connection();
                            PlayQuran_Visual.this.bindServicePlayer();
                        }
                        PlayQuran_Visual playQuran_Visual = PlayQuran_Visual.this;
                        playQuran_Visual.playAyaNow(playQuran_Visual.posAya);
                        break;
                    }
                case R.id.mp_record /* 2131296742 */:
                    if (PlayQuran_Visual.this.recordService.isRunning()) {
                        PlayQuran_Visual.this.recordService.stopRecord();
                        PlayQuran_Visual.this.btRecord.setImageResource(R.drawable.ic_mp_record_white_24dp);
                        Log.d(DB_GBookmarks.LOG_TAG, "Запись остановлена ");
                        break;
                    } else {
                        new AlertDialog.Builder(PlayQuran_Visual.this.ctx).setTitle("Видеозапись").setMessage("Записать видео с экрана?").setPositiveButton(R.string.yes, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual.4.2
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                if (Build.VERSION.SDK_INT >= 21) {
                                    ((Activity) PlayQuran_Visual.this.ctx).startActivityForResult(PlayQuran_Visual.this.projectionManager.createScreenCaptureIntent(), 101);
                                    Log.d(DB_GBookmarks.LOG_TAG, "Запись пошла ");
                                }
                            }
                        }).setNegativeButton(R.string.cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual.4.1
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                            }
                        }).setIcon(android.R.drawable.ic_dialog_alert).show();
                        break;
                    }
                case R.id.mp_setting /* 2131296744 */:
                    Intent intent = new Intent();
                    intent.setClass(PlayQuran_Visual.this.ctx, AudioDlg_Activity.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, PlayQuran_Visual.QURAN_VISUAL_PLAYER_PREF);
                    PlayQuran_Visual.this.ctx.startActivity(intent);
                    break;
                case R.id.mp_stop /* 2131296747 */:
                    PlayQuran_Visual.this.setPlayerNewState(6);
                    if (PlayQuran_Visual.this.recordService.isRunning()) {
                        PlayQuran_Visual.this.recordService.stopRecord();
                        PlayQuran_Visual.this.btRecord.setImageResource(R.drawable.ic_mp_record_white_24dp);
                        Log.d(DB_GBookmarks.LOG_TAG, "Запись остановлена ");
                        break;
                    }
                    break;
                case R.id.text_switcher /* 2131297045 */:
                    SharedPreferences sharedPreferences = PlayQuran_Visual.this.ctx.getSharedPreferences("pref_Quran_Visual", 0);
                    SharedPreferences.Editor edit = sharedPreferences.edit();
                    if (sharedPreferences.getString("lastFontPrefChoose", MenuF_Fonts.FONT_KEY_PEREVOD).equals(MenuF_Fonts.FONT_KEY_PEREVOD)) {
                        edit.putString("lastFontPrefChoose", MenuF_Fonts.FONT_KEY_ARAB);
                    } else {
                        edit.putString("lastFontPrefChoose", MenuF_Fonts.FONT_KEY_PEREVOD);
                    }
                    edit.apply();
                    break;
            }
        }
    };

    public PlayQuran_Visual(Context context, int i, int i2, Q_VisualAya.Content content) {
        this.ctx = context;
        this.rootClass = (Q_VisualAya) context;
        Log.d(DB_GBookmarks.LOG_TAG, "PlayQuran_Visual Создали Хэлпер ПЛЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕР");
        this.posSura = i;
        this.posAya = i2;
        this.mContentScrollView = content;
        this.sPref = context.getSharedPreferences(QURAN_VISUAL_PLAYER_PREF, 0);
        layouts();
        Bottoms_Inint();
        perviiPuskCheck();
        if (Build.VERSION.SDK_INT >= 21) {
            this.projectionManager = (MediaProjectionManager) context.getSystemService("media_projection");
        }
        broadcast_Connection();
        bindServicePlayer();
    }

    public PlayQuran_Visual(Context context, int i, int i2, int i3, String str, Q_VisualAya.Content content) {
        this.ctx = context;
        this.rootClass = (Q_VisualAya) context;
        Log.d(DB_GBookmarks.LOG_TAG, "PlayQuran_Visual Создали Хэлпер ПЛЕЕЕЕР для КРАСИВОГО ЧТЕНИЯ");
        this.posSura = i;
        this.posAya = i2;
        this.mContentScrollView = content;
        this.chtecKorana_adr = str;
        this.isNiceReadRolik = true;
        this.stopLastAyaRolik = i3;
        layouts();
        Bottoms_Inint();
        mStartService(new Intent(context, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", 500).putExtra("posSura", i).putExtra("posAya", i2).putExtra("nice_read_aya_end", i3).putExtra("nice_read_Chtec", str).putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_VISUAL_PLAYER_PREF));
        broadcast_Connection();
        bindServicePlayer();
    }

    private void perviiPuskCheck() {
        if (this.sPref.getBoolean("First_Start", true)) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putBoolean("First_Start", false);
            edit.putBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, false);
            edit.putString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
            edit.putBoolean(DialogSoundVolume.TRANSLATE_ON_AUDIO, false);
            edit.putBoolean(DialogSoundVolume.TAFSIR_ON_AUDIO, false);
            edit.apply();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bindServicePlayer() {
        this.isBoundPlayService = true;
        this.intentBind = new Intent("ing.galgaev.quran.service.Quran_Audio_Service");
        this.sConn = new ServiceConnection() { // from class: ing.galgaev.quran.common.PlayQuran_Visual.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                Log.d(DB_GBookmarks.LOG_TAG, "PlayQuran_Visual Player onServiceConnected!!");
                PlayQuran_Visual playQuran_Visual = PlayQuran_Visual.this;
                playQuran_Visual.isBoundPlayService = true;
                playQuran_Visual.playerService = ((Quran_Audio_Service.MyBinder) iBinder).getService();
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                Log.d(DB_GBookmarks.LOG_TAG, "PlayQuran_Visual Player onServiceDisconnected!!");
                PlayQuran_Visual.this.isBoundPlayService = false;
            }
        };
        this.ctx.bindService(new Intent(this.ctx, (Class<?>) Quran_Audio_Service.class), this.sConn, 0);
        startRecordScreenService();
    }

    private void startRecordScreenService() {
        Context context = this.ctx;
        context.startService(new Intent(context, (Class<?>) RecordService.class));
        Context context2 = this.ctx;
        context2.bindService(new Intent(context2, (Class<?>) RecordService.class), this.connectionRec, 0);
    }

    public void startScreenRecord(int i, int i2, Intent intent) {
        if (i == 101 && i2 == -1) {
            this.recordService.setMediaProject(this.projectionManager.getMediaProjection(i2, intent));
            this.recordService.startRecord();
            this.btRecord.setImageResource(R.drawable.ic_mp_record_red_24dp);
            Log.d(DB_GBookmarks.LOG_TAG, "∟∟ Record Start");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void broadcast_Connection() {
        this.br = new BroadcastReceiver() { // from class: ing.galgaev.quran.common.PlayQuran_Visual.3
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int intExtra2 = intent.getIntExtra("result", 0);
                Log.d(DB_GBookmarks.LOG_TAG, "broadcast_Connection - " + intExtra);
                if (intExtra == 500) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ПЛЕЕЕР - ");
                    if (intExtra2 == 1) {
                        Log.d(DB_GBookmarks.LOG_TAG, "ПЛЕЕЕР - MP_STATE_PLAYING");
                    }
                    if (intExtra2 == 9) {
                        Log.d(DB_GBookmarks.LOG_TAG, "ПЛЕЕЕР - MP_STATE_END");
                        if (PlayQuran_Visual.this.rootClass != null && (PlayQuran_Visual.this.rootClass.isActivityResumed | (!PlayQuran_Visual.this.isRootClassDestroyed))) {
                            PlayQuran_Visual.this.rootClass.hideUi();
                            PlayQuran_Visual.this.rootClass.playerEnd();
                        }
                    }
                    if (intExtra2 == 101) {
                        Log.d(DB_GBookmarks.LOG_TAG, "ПЛЕЕЕР - MP_TURN_OFF");
                        if (PlayQuran_Visual.this.rootClass != null) {
                            PlayQuran_Visual.this.rootClass.finish();
                        }
                    }
                }
                if (intExtra == 1) {
                    PlayQuran_Visual.this.state_PLAY();
                }
                if (intExtra == 2) {
                    PlayQuran_Visual.this.state_PAUSE();
                }
                if (intExtra == 9) {
                    PlayQuran_Visual.this.state_END();
                }
                if (intExtra == 21) {
                    PlayQuran_Visual.this.posSura = intExtra2;
                    PlayQuran_Visual.this.rootClass.changeVisaulAya(intExtra2, 1);
                }
                if (intExtra == 6) {
                    PlayQuran_Visual.this.unBindService();
                    if (!PlayQuran_Visual.this.isNiceReadRolik) {
                        PlayQuran_Visual.this.state_STOP();
                    }
                }
                if (intExtra == 11) {
                    Log.d(DB_GBookmarks.LOG_TAG, "PlayQuran_Visual MP_UI_NEXT_STEP()");
                    PlayQuran_Visual.this.posAya = intExtra2;
                    PlayQuran_Visual.this.rootVisualPositon();
                }
                if (intExtra == 700) {
                    PlayQuran_Visual.this.loadingPanelInit(intent.getStringExtra("message"));
                }
                if (intExtra == 701) {
                    PlayQuran_Visual.this.downloawdingInProcess();
                    PlayQuran_Visual.this.myProgressBar.setProgress(intExtra2);
                }
                if (intExtra == 702 && PlayQuran_Visual.this.loading_panel != null) {
                    PlayQuran_Visual.this.loading_panel.setVisibility(8);
                }
                if (intExtra == 101010) {
                    PlayQuran_Visual.this.btRecord.setImageResource(R.drawable.ic_mp_record_white_24dp);
                }
            }
        };
        this.ctx.registerReceiver(this.br, new IntentFilter("ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void unBindService() {
        Log.d(DB_GBookmarks.LOG_TAG, "PlayQuran Visual unBindService()");
        if (this.isBoundPlayService) {
            this.ctx.unregisterReceiver(this.br);
            this.ctx.unbindService(this.sConn);
            this.ctx.unbindService(this.connectionRec);
            this.isBoundPlayService = false;
        }
    }

    public void destroyPlayer() {
        Log.d(DB_GBookmarks.LOG_TAG, "* destroyPlayer ");
        if (this.isBoundPlayService) {
            setPlayerNewState(6);
        }
        unBindService();
        state_PAUSE();
        this.isRootClassDestroyed = true;
        this.ctx = null;
        this.rootClass = null;
    }

    public void setNewPOSITION(int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, "PlayQuran_Vusual setNewPOSITION проигрывателя " + i2);
        this.posSura = i;
        this.posAya = i2;
        if (this.mediaPlayerState != 0) {
            playAyaNow(i2);
        }
    }

    private void mStartService(Intent intent) {
        if (Build.VERSION.SDK_INT >= 26) {
            this.ctx.startForegroundService(intent);
        } else {
            this.ctx.startService(intent);
        }
    }

    public void playAyaNow(int i) {
        mStartService(new Intent(this.ctx, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", 100).putExtra("posSura", this.posSura).putExtra("posAya", i).putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_VISUAL_PLAYER_PREF));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPlayerNewState(int i) {
        mStartService(new Intent(this.ctx, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", i).putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_VISUAL_PLAYER_PREF));
    }

    public void resumePlayerSD(int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, "PlatQuranVisual resumePlayer()");
        if (this.isBoundPlayService && (!this.isNiceReadRolik)) {
            Log.d(DB_GBookmarks.LOG_TAG, "PlatQuranVisual isBoundPlayService  resumePlayer " + i + "," + i2);
            mStartService(new Intent(this.ctx, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", 20).putExtra("posSura", this.posSura).putExtra("posAya", i2).putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_VISUAL_PLAYER_PREF));
        }
    }

    private void layouts() {
        this.player_panel = (LinearLayout) ((Activity) this.ctx).findViewById(R.id.linLay_player_panel);
        this.player_panel.setVisibility(0);
    }

    private void Bottoms_Inint() {
        this.btPlayPause = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_play_pause);
        this.btStop = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_stop);
        this.btNext = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_next);
        this.btBack = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_back);
        this.btRecord = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_record);
        this.btSettings = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_setting);
        ((ImageView) ((Activity) this.ctx).findViewById(R.id.text_switcher)).setOnClickListener(this.onPlayerPanelClickListener);
        this.btPlayPause.setOnClickListener(this.onPlayerPanelClickListener);
        this.btStop.setOnClickListener(this.onPlayerPanelClickListener);
        this.btNext.setOnClickListener(this.onPlayerPanelClickListener);
        this.btBack.setOnClickListener(this.onPlayerPanelClickListener);
        this.btSettings.setOnClickListener(this.onPlayerPanelClickListener);
        if (Build.VERSION.SDK_INT >= 21) {
            this.btRecord.setOnClickListener(this.onPlayerPanelClickListener);
        } else {
            this.btRecord.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void downloawdingInProcess() {
        if (this.loading_panel == null) {
            this.loading_panel = (LinearLayout) ((Activity) this.ctx).findViewById(R.id.linLay_loading_panel);
            this.loading_panel.setVisibility(0);
            this.myProgressBar = (ProgressBar) ((Activity) this.ctx).findViewById(R.id.progressBarLoading);
            this.myProgressBar.setMax(100);
            this.tvStatus = (TextView) ((Activity) this.ctx).findViewById(R.id.tv_statusLoading);
            this.tvStatus.setText("Загрузка продолжается");
        }
    }

    void loadingPanelInit(String str) {
        if (this.loading_panel == null) {
            this.loading_panel = (LinearLayout) ((Activity) this.ctx).findViewById(R.id.linLay_loading_panel);
            this.myProgressBar = (ProgressBar) ((Activity) this.ctx).findViewById(R.id.progressBarLoading);
            this.tvStatus = (TextView) ((Activity) this.ctx).findViewById(R.id.tv_statusLoading);
        }
        this.loading_panel.setVisibility(0);
        this.tvStatus.setText(str);
        this.myProgressBar.setProgress(0);
    }

    public String getImyaChteca() {
        return this.playerService.getImyaChteca();
    }

    public Uri getAyaUri() {
        return this.playerService.getAyaUri();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PLAY() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_pause);
        this.mediaPlayerState = 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PAUSE() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
        this.mediaPlayerState = 2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_STOP() {
        this.mediaPlayerState = 0;
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
        Q_VisualAya q_VisualAya = this.rootClass;
        if (q_VisualAya != null) {
            q_VisualAya.playerEnd();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_END() {
        Log.d(DB_GBookmarks.LOG_TAG, "state_END");
        this.mediaPlayerState = 2;
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
        this.rootClass.playerEnd();
    }

    public boolean isPlaying() {
        return (this.mediaPlayerState == 2) | (this.mediaPlayerState == 1);
    }

    private void state_PREPARING() {
        state_PLAY();
        this.mediaPlayerState = 3;
    }

    public int getDurationAya() {
        return this.playerService.getDurationAya();
    }

    public int getAyaCurrentPos() {
        return this.playerService.getAyaCurrentPos();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rootVisualPositon() {
        int i = this.posAya;
        if (i > 0) {
            this.rootClass.newAyaPlayer(i);
        } else {
            this.rootClass.newAyaPlayer(1);
        }
    }

    public int getPlayingAya() {
        return this.posAya - 1;
    }
}
