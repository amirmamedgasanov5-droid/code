package app.sakina.reader.core;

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
import app.sakina.reader.ImmersiveScreen;
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.dialogs.DialogSoundVolume;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.services.RecitationService;
import app.sakina.reader.services.RecordService;

public class ImmersivePlayer {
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
    ImmersiveScreen.Content mContentScrollView;
    ProgressBar myProgressBar;
    RecitationService playerService;
    LinearLayout player_panel;
    private int posAya;
    private int posSura;
    private MediaProjectionManager projectionManager;
    private RecordService recordService;
    ImmersiveScreen rootClass;
    ServiceConnection sConn;
    SharedPreferences sPref;
    private int stopLastAyaRolik;
    TextView tvStatus;
    final String LOG = BookmarksDb.LOG_TAG;
    public int mediaPlayerState = 0;
    public final int MP_STATE_NOTSTARTER = 0;
    public final int MP_STATE_PLAYING = 1;
    public final int MP_STATE_PAUSING = 2;
    public final int MP_STATE_PREPARING = 3;
    boolean isBoundPlayService = false;
    private ServiceConnection connectionRec = new ServiceConnection() {
        @Override
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            DisplayMetrics displayMetrics = new DisplayMetrics();
            ((Activity) ImmersivePlayer.this.ctx).getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
            ImmersivePlayer.this.recordService = ((RecordService.RecordBinder) iBinder).getRecordService();
            ImmersivePlayer.this.recordService.setConfig(displayMetrics.widthPixels, displayMetrics.heightPixels, displayMetrics.densityDpi);
            ImmersivePlayer.this.btRecord.setImageResource(ImmersivePlayer.this.recordService.isRunning() ? R.drawable.ic_mp_record_red_24dp : R.drawable.ic_mp_record_white_24dp);
            AppLog.d(BookmarksDb.LOG_TAG, "∟∟ Record Service Connected");
        }

        @Override
        public void onServiceDisconnected(ComponentName componentName) {
            AppLog.d(BookmarksDb.LOG_TAG, "∟∟ Record Service Disonnected");
        }
    };
    View.OnClickListener onPlayerPanelClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            AppLog.d(BookmarksDb.LOG_TAG, "Состояние проигрывателя " + ImmersivePlayer.this.mediaPlayerState);
            switch (view.getId()) {
                case R.id.mp_back /* 2131296724 */:
                    ImmersivePlayer.this.setPlayerNewState(5);
                    break;
                case R.id.mp_next /* 2131296734 */:
                    ImmersivePlayer.this.setPlayerNewState(4);
                    break;
                case R.id.mp_play_pause /* 2131296736 */:
                    if (ImmersivePlayer.this.mediaPlayerState != 0) {
                        ImmersivePlayer.this.setPlayerNewState(7);
                        break;
                    } else {
                        if (!ImmersivePlayer.this.isBoundPlayService) {
                            ImmersivePlayer.this.broadcast_Connection();
                            ImmersivePlayer.this.bindServicePlayer();
                        }
                        ImmersivePlayer playQuran_Visual = ImmersivePlayer.this;
                        playQuran_Visual.playAyaNow(playQuran_Visual.posAya);
                        break;
                    }
                case R.id.mp_record /* 2131296742 */:
                    if (ImmersivePlayer.this.recordService.isRunning()) {
                        ImmersivePlayer.this.recordService.stopRecord();
                        ImmersivePlayer.this.btRecord.setImageResource(R.drawable.ic_mp_record_white_24dp);
                        AppLog.d(BookmarksDb.LOG_TAG, "Запись остановлена ");
                        break;
                    } else {
                        new AlertDialog.Builder(ImmersivePlayer.this.ctx).setTitle("Видеозапись").setMessage("Записать видео с экрана?").setPositiveButton(R.string.yes, new DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(DialogInterface dialogInterface, int i) {
                                if (Build.VERSION.SDK_INT >= 21) {
                                    ((Activity) ImmersivePlayer.this.ctx).startActivityForResult(ImmersivePlayer.this.projectionManager.createScreenCaptureIntent(), 101);
                                    AppLog.d(BookmarksDb.LOG_TAG, "Запись пошла ");
                                }
                            }
                        }).setNegativeButton(R.string.cancel, new DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(DialogInterface dialogInterface, int i) {
                            }
                        }).setIcon(android.R.drawable.ic_dialog_alert).show();
                        break;
                    }
                case R.id.mp_setting /* 2131296744 */:
                    Intent intent = new Intent();
                    intent.setClass(ImmersivePlayer.this.ctx, AudioDialogActivity.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, ImmersivePlayer.QURAN_VISUAL_PLAYER_PREF);
                    ImmersivePlayer.this.ctx.startActivity(intent);
                    break;
                case R.id.mp_stop /* 2131296747 */:
                    ImmersivePlayer.this.setPlayerNewState(6);
                    if (ImmersivePlayer.this.recordService.isRunning()) {
                        ImmersivePlayer.this.recordService.stopRecord();
                        ImmersivePlayer.this.btRecord.setImageResource(R.drawable.ic_mp_record_white_24dp);
                        AppLog.d(BookmarksDb.LOG_TAG, "Запись остановлена ");
                        break;
                    }
                    break;
                case R.id.text_switcher /* 2131297045 */:
                    SharedPreferences sharedPreferences = ImmersivePlayer.this.ctx.getSharedPreferences("pref_Quran_Visual", 0);
                    SharedPreferences.Editor edit = sharedPreferences.edit();
                    if (sharedPreferences.getString("lastFontPrefChoose", SettingsFonts.FONT_KEY_PEREVOD).equals(SettingsFonts.FONT_KEY_PEREVOD)) {
                        edit.putString("lastFontPrefChoose", SettingsFonts.FONT_KEY_ARAB);
                    } else {
                        edit.putString("lastFontPrefChoose", SettingsFonts.FONT_KEY_PEREVOD);
                    }
                    edit.apply();
                    break;
            }
        }
    };

    public ImmersivePlayer(Context context, int i, int i2, ImmersiveScreen.Content content) {
        this.ctx = context;
        this.rootClass = (ImmersiveScreen) context;
        AppLog.d(BookmarksDb.LOG_TAG, "PlayQuran_Visual Создали Хэлпер ПЛЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕР");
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

    public ImmersivePlayer(Context context, int i, int i2, int i3, String str, ImmersiveScreen.Content content) {
        this.ctx = context;
        this.rootClass = (ImmersiveScreen) context;
        AppLog.d(BookmarksDb.LOG_TAG, "PlayQuran_Visual Создали Хэлпер ПЛЕЕЕЕР для КРАСИВОГО ЧТЕНИЯ");
        this.posSura = i;
        this.posAya = i2;
        this.mContentScrollView = content;
        this.chtecKorana_adr = str;
        this.isNiceReadRolik = true;
        this.stopLastAyaRolik = i3;
        layouts();
        Bottoms_Inint();
        mStartService(new Intent(context, (Class<?>) RecitationService.class).putExtra("MP_NEW_STATE", 500).putExtra("posSura", i).putExtra("posAya", i2).putExtra("nice_read_aya_end", i3).putExtra("nice_read_Chtec", str).putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_VISUAL_PLAYER_PREF));
        broadcast_Connection();
        bindServicePlayer();
    }

    private void perviiPuskCheck() {
        if (this.sPref.getBoolean("First_Start", true)) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putBoolean("First_Start", false);
            edit.putBoolean(AudioDialogActivity.IS_BEZiNTERVAL_MODE, false);
            edit.putString(AudioDialogActivity.SELECTED_CHTEC_INTERVAL, AudioDialogActivity.DEFAULT_CHTEC_INTERVAL);
            edit.putBoolean(DialogSoundVolume.TRANSLATE_ON_AUDIO, false);
            edit.putBoolean(DialogSoundVolume.TAFSIR_ON_AUDIO, false);
            edit.apply();
        }
    }

    public void bindServicePlayer() {
        this.isBoundPlayService = true;
        this.intentBind = new Intent("app.sakina.reader.services.RecitationService");
        this.sConn = new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                AppLog.d(BookmarksDb.LOG_TAG, "PlayQuran_Visual Player onServiceConnected!!");
                ImmersivePlayer playQuran_Visual = ImmersivePlayer.this;
                playQuran_Visual.isBoundPlayService = true;
                playQuran_Visual.playerService = ((RecitationService.MyBinder) iBinder).getService();
            }

            @Override
            public void onServiceDisconnected(ComponentName componentName) {
                AppLog.d(BookmarksDb.LOG_TAG, "PlayQuran_Visual Player onServiceDisconnected!!");
                ImmersivePlayer.this.isBoundPlayService = false;
            }
        };
        this.ctx.bindService(new Intent(this.ctx, (Class<?>) RecitationService.class), this.sConn, 0);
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
            AppLog.d(BookmarksDb.LOG_TAG, "∟∟ Record Start");
        }
    }

    public void broadcast_Connection() {
        this.br = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int intExtra2 = intent.getIntExtra("result", 0);
                AppLog.d(BookmarksDb.LOG_TAG, "broadcast_Connection - " + intExtra);
                if (intExtra == 500) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ПЛЕЕЕР - ");
                    if (intExtra2 == 1) {
                        AppLog.d(BookmarksDb.LOG_TAG, "ПЛЕЕЕР - MP_STATE_PLAYING");
                    }
                    if (intExtra2 == 9) {
                        AppLog.d(BookmarksDb.LOG_TAG, "ПЛЕЕЕР - MP_STATE_END");
                        if (ImmersivePlayer.this.rootClass != null && (ImmersivePlayer.this.rootClass.isActivityResumed | (!ImmersivePlayer.this.isRootClassDestroyed))) {
                            ImmersivePlayer.this.rootClass.hideUi();
                            ImmersivePlayer.this.rootClass.playerEnd();
                        }
                    }
                    if (intExtra2 == 101) {
                        AppLog.d(BookmarksDb.LOG_TAG, "ПЛЕЕЕР - MP_TURN_OFF");
                        if (ImmersivePlayer.this.rootClass != null) {
                            ImmersivePlayer.this.rootClass.finish();
                        }
                    }
                }
                if (intExtra == 1) {
                    ImmersivePlayer.this.state_PLAY();
                }
                if (intExtra == 2) {
                    ImmersivePlayer.this.state_PAUSE();
                }
                if (intExtra == 9) {
                    ImmersivePlayer.this.state_END();
                }
                if (intExtra == 21) {
                    ImmersivePlayer.this.posSura = intExtra2;
                    ImmersivePlayer.this.rootClass.changeVisaulAya(intExtra2, 1);
                }
                if (intExtra == 6) {
                    ImmersivePlayer.this.unBindService();
                    if (!ImmersivePlayer.this.isNiceReadRolik) {
                        ImmersivePlayer.this.state_STOP();
                    }
                }
                if (intExtra == 11) {
                    AppLog.d(BookmarksDb.LOG_TAG, "PlayQuran_Visual MP_UI_NEXT_STEP()");
                    ImmersivePlayer.this.posAya = intExtra2;
                    ImmersivePlayer.this.rootVisualPositon();
                }
                if (intExtra == 700) {
                    ImmersivePlayer.this.loadingPanelInit(intent.getStringExtra("message"));
                }
                if (intExtra == 701) {
                    ImmersivePlayer.this.downloawdingInProcess();
                    ImmersivePlayer.this.myProgressBar.setProgress(intExtra2);
                }
                if (intExtra == 702 && ImmersivePlayer.this.loading_panel != null) {
                    ImmersivePlayer.this.loading_panel.setVisibility(8);
                }
                if (intExtra == 101010) {
                    ImmersivePlayer.this.btRecord.setImageResource(R.drawable.ic_mp_record_white_24dp);
                }
            }
        };
        this.ctx.registerReceiver(this.br, new IntentFilter("app.sakina.reader.services.Quran_Audio_Service_BROADCAST"));
    }

    public void unBindService() {
        AppLog.d(BookmarksDb.LOG_TAG, "PlayQuran Visual unBindService()");
        if (this.isBoundPlayService) {
            this.ctx.unregisterReceiver(this.br);
            this.ctx.unbindService(this.sConn);
            this.ctx.unbindService(this.connectionRec);
            this.isBoundPlayService = false;
        }
    }

    public void destroyPlayer() {
        AppLog.d(BookmarksDb.LOG_TAG, "* destroyPlayer ");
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
        AppLog.d(BookmarksDb.LOG_TAG, "PlayQuran_Vusual setNewPOSITION проигрывателя " + i2);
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
        mStartService(new Intent(this.ctx, (Class<?>) RecitationService.class).putExtra("MP_NEW_STATE", 100).putExtra("posSura", this.posSura).putExtra("posAya", i).putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_VISUAL_PLAYER_PREF));
    }

    public void setPlayerNewState(int i) {
        mStartService(new Intent(this.ctx, (Class<?>) RecitationService.class).putExtra("MP_NEW_STATE", i).putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_VISUAL_PLAYER_PREF));
    }

    public void resumePlayerSD(int i, int i2) {
        AppLog.d(BookmarksDb.LOG_TAG, "PlatQuranVisual resumePlayer()");
        if (this.isBoundPlayService && (!this.isNiceReadRolik)) {
            AppLog.d(BookmarksDb.LOG_TAG, "PlatQuranVisual isBoundPlayService  resumePlayer " + i + "," + i2);
            mStartService(new Intent(this.ctx, (Class<?>) RecitationService.class).putExtra("MP_NEW_STATE", 20).putExtra("posSura", this.posSura).putExtra("posAya", i2).putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_VISUAL_PLAYER_PREF));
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

    public void state_PLAY() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_pause);
        this.mediaPlayerState = 1;
    }

    public void state_PAUSE() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
        this.mediaPlayerState = 2;
    }

    public void state_STOP() {
        this.mediaPlayerState = 0;
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
        ImmersiveScreen q_VisualAya = this.rootClass;
        if (q_VisualAya != null) {
            q_VisualAya.playerEnd();
        }
    }

    public void state_END() {
        AppLog.d(BookmarksDb.LOG_TAG, "state_END");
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
