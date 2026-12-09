package ing.galgaev.quran.common;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.os.Build;
import android.os.IBinder;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.service.Quran_Audio_Service;

/* loaded from: classes.dex */
public class PlayQuran_ListMiX {
    public static final String PREF_AUDIO_LISTMiX = "audio_nastr";
    Activity act;
    BroadcastReceiver br;
    ImageView btAudioSettings;
    ImageView btBack;
    ImageView btNext;
    ImageView btPlayPause;
    ImageView btStop;
    Intent intentBind;
    AudioLink link_UI;
    private LinearLayout loading_panel;
    private ProgressBar myProgressBar;
    int nomerAyaPlayer;
    int nomerSuriInt;
    LinearLayout player_panel;
    private TextView tvStatus;
    View.OnClickListener onPlayerClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_ListMiX.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            switch (view.getId()) {
                case R.id.mp_back /* 2131296724 */:
                    PlayQuran_ListMiX.this.setPlayerNewState(5);
                    break;
                case R.id.mp_next /* 2131296734 */:
                    PlayQuran_ListMiX.this.setPlayerNewState(4);
                    break;
                case R.id.mp_play_pause /* 2131296736 */:
                    PlayQuran_ListMiX.this.setPlayerNewState(7);
                    break;
                case R.id.mp_setting /* 2131296744 */:
                    Intent intent = new Intent();
                    intent.setClass(PlayQuran_ListMiX.this.act, AudioDlg_Activity.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, PlayQuran_ListMiX.PREF_AUDIO_LISTMiX);
                    PlayQuran_ListMiX.this.act.startActivity(intent);
                    break;
                case R.id.mp_stop /* 2131296747 */:
                    PlayQuran_ListMiX.this.setPlayerNewState(6);
                    break;
            }
        }
    };
    boolean isBoundPlayService = false;
    private ServiceConnection sConn = new ServiceConnection() { // from class: ing.galgaev.quran.common.PlayQuran_ListMiX.2
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            Log.d(DB_GBookmarks.LOG_TAG, "ListMiX Player !!!!!!onServiceConnected!!");
            PlayQuran_ListMiX playQuran_ListMiX = PlayQuran_ListMiX.this;
            playQuran_ListMiX.isBoundPlayService = true;
            playQuran_ListMiX.broadcast_Connection();
            PlayQuran_ListMiX playQuran_ListMiX2 = PlayQuran_ListMiX.this;
            playQuran_ListMiX2.resumePlayerSD(playQuran_ListMiX2.nomerSuriInt, PlayQuran_ListMiX.this.nomerAyaPlayer);
            PlayQuran_ListMiX.this.playerLayoutInt();
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            Log.d(DB_GBookmarks.LOG_TAG, "ListMiX Player !!!!!!!!!!!!!onServiceDisconnected!!");
            PlayQuran_ListMiX.this.isBoundPlayService = false;
        }
    };

    public interface AudioLink {
        void audioBottom_Next(int i);

        void audioBottom_Previous(int i);

        void audioError(int i);

        void audioNextStep(int i, int i2, int i3);

        void audioStop(int i, int i2);
    }

    public PlayQuran_ListMiX(Activity activity, int i, int i2, AudioLink audioLink) {
        this.act = activity;
        this.nomerSuriInt = i;
        this.nomerAyaPlayer = i2;
        this.link_UI = audioLink;
    }

    public void setNewPos(int i, int i2) {
        this.nomerSuriInt = i;
        this.nomerAyaPlayer = i2;
    }

    public int getAudioSuraNum() {
        return this.nomerSuriInt;
    }

    private void bottomsPlayer() {
        this.btStop = (ImageView) this.act.findViewById(R.id.mp_stop);
        this.btNext = (ImageView) this.act.findViewById(R.id.mp_next);
        this.btBack = (ImageView) this.act.findViewById(R.id.mp_back);
        this.btPlayPause = (ImageView) this.act.findViewById(R.id.mp_play_pause);
        this.btAudioSettings = (ImageView) this.act.findViewById(R.id.mp_setting);
        this.btAudioSettings.setOnClickListener(this.onPlayerClickListener);
        this.btPlayPause.setOnClickListener(this.onPlayerClickListener);
        this.btStop.setOnClickListener(this.onPlayerClickListener);
        this.btNext.setOnClickListener(this.onPlayerClickListener);
        this.btBack.setOnClickListener(this.onPlayerClickListener);
    }

    public void playAyaNow(int i) {
        Intent putExtra = new Intent(this.act, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", 100).putExtra("posSura", this.nomerSuriInt).putExtra("posAya", i).putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_AUDIO_LISTMiX);
        if (Build.VERSION.SDK_INT >= 26) {
            this.act.startForegroundService(putExtra);
        } else {
            this.act.startService(putExtra);
        }
        playerLayoutInt();
        bindServicePlayer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPlayerNewState(int i) {
        Intent putExtra = new Intent(this.act, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", i);
        if (Build.VERSION.SDK_INT >= 26) {
            this.act.startForegroundService(putExtra);
        } else {
            this.act.startService(putExtra);
        }
    }

    public void resumePlayerSD(int i, int i2) {
        this.nomerSuriInt = i;
        this.nomerAyaPlayer = i2;
        if (this.isBoundPlayService) {
            Log.d(Log.MY_LOGS, "LIST MIX resumePlayerSD()--> resumePlayer " + i + "," + i2);
            Intent putExtra = new Intent(this.act, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", 20).putExtra("posSura", this.nomerSuriInt).putExtra("posAya", i2).putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_AUDIO_LISTMiX);
            if (Build.VERSION.SDK_INT >= 26) {
                this.act.startForegroundService(putExtra);
            } else {
                this.act.startService(putExtra);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PLAY() {
        Log.d(DB_GBookmarks.LOG_TAG, "ListMix state_PLAY");
        LinearLayout linearLayout = this.player_panel;
        if (linearLayout == null) {
            return;
        }
        linearLayout.setVisibility(0);
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_pause);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PAUSE() {
        Log.d(DB_GBookmarks.LOG_TAG, "ListMix state_PAUSE");
        if (this.player_panel == null) {
            return;
        }
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playerLayoutInt() {
        if (this.player_panel == null) {
            this.player_panel = (LinearLayout) this.act.findViewById(R.id.linLay_player_panel);
            bottomsPlayer();
        }
        this.player_panel.setVisibility(0);
    }

    public void bindServicePlayer() {
        Log.d(DB_GBookmarks.LOG_TAG, "ListMiX Player !!!!!!bindServicePlayer ПРОВЕРКА");
        this.intentBind = new Intent("ing.galgaev.quran.service.Quran_Audio_Service");
        this.act.bindService(new Intent(this.act, (Class<?>) Quran_Audio_Service.class), this.sConn, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void broadcast_Connection() {
        this.br = new BroadcastReceiver() { // from class: ing.galgaev.quran.common.PlayQuran_ListMiX.3
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int intExtra2 = intent.getIntExtra("result", 0);
                if (intExtra == 1) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_STATE_PLAYING");
                    PlayQuran_ListMiX.this.state_PLAY();
                }
                if (intExtra == 2) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_STATE_PAUSING");
                    PlayQuran_ListMiX.this.state_PAUSE();
                }
                if (intExtra == 9) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_STATE_END");
                    PlayQuran_ListMiX.this.state_PAUSE();
                    PlayQuran_ListMiX.this.link_UI.audioStop(intent.getIntExtra(Quran_Audio_Service.BR_RESULT_TWO, 0), PlayQuran_ListMiX.this.nomerAyaPlayer);
                }
                if (intExtra == 4) {
                    PlayQuran_ListMiX.this.link_UI.audioBottom_Next(intExtra2);
                }
                if (intExtra == 21 && (PlayQuran_ListMiX.this.act.getApplication() instanceof MyApp) && ((MyApp) PlayQuran_ListMiX.this.act.getApplication()).listMiX != null) {
                    ((MyApp) PlayQuran_ListMiX.this.act.getApplication()).listMiX.someEvent(intExtra2, 1);
                }
                if (intExtra == 5) {
                    PlayQuran_ListMiX.this.link_UI.audioBottom_Previous(intExtra2);
                }
                if (intExtra == 6) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_PUSH_STOP");
                    PlayQuran_ListMiX.this.unBindService();
                    PlayQuran_ListMiX.this.player_panel.setVisibility(8);
                    PlayQuran_ListMiX.this.link_UI.audioStop(intent.getIntExtra(Quran_Audio_Service.BR_RESULT_TWO, 0), PlayQuran_ListMiX.this.nomerAyaPlayer);
                    PlayQuran_ListMiX.this.hideLoadingMenu();
                }
                if (intExtra == 22) {
                    PlayQuran_ListMiX.this.link_UI.audioError(0);
                }
                if (intExtra == 12) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_UI_HIDE_PLAY_PANEL");
                    PlayQuran_ListMiX.this.player_panel.setVisibility(8);
                }
                if (intExtra == 11) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_UI_NEXT_STEP");
                    PlayQuran_ListMiX.this.link_UI.audioNextStep(intent.getIntExtra("MP_TEXT_PLAYING", 1), intent.getIntExtra(Quran_Audio_Service.BR_RESULT_TWO, 0), intExtra2);
                }
                if (intExtra == 700) {
                    PlayQuran_ListMiX.this.loadingPanelInit(intent.getStringExtra("message"));
                }
                if (intExtra == 701) {
                    PlayQuran_ListMiX.this.downloawdingInitUI();
                    Log.d(DB_GBookmarks.LOG_TAG, " UI set Progress Result - " + intExtra2);
                    PlayQuran_ListMiX.this.myProgressBar.setProgress(intExtra2);
                }
                if (intExtra == 702) {
                    PlayQuran_ListMiX.this.hideLoadingMenu();
                }
            }
        };
        this.act.registerReceiver(this.br, new IntentFilter("ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideLoadingMenu() {
        downloawdingInitUI();
        this.loading_panel.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void downloawdingInitUI() {
        if (this.loading_panel == null) {
            this.player_panel.setVisibility(8);
            this.loading_panel = (LinearLayout) this.act.findViewById(R.id.linLay_loading_panel);
            this.myProgressBar = (ProgressBar) this.act.findViewById(R.id.progressBarLoading);
            this.tvStatus = (TextView) this.act.findViewById(R.id.tv_statusLoading);
            this.loading_panel.setVisibility(0);
            this.tvStatus.setText("Загрузка продолжается");
        }
    }

    public void unBindService() {
        Log.d(DB_GBookmarks.LOG_TAG, "ListMiX unBindService()");
        if (this.isBoundPlayService) {
            Log.d(DB_GBookmarks.LOG_TAG, "ListMiX unBindService() ПРОШЕЛ БУДЕТ ОТКЛЮЧАТЬ");
            this.act.unbindService(this.sConn);
            this.act.unregisterReceiver(this.br);
            this.isBoundPlayService = false;
        }
    }

    void loadingPanelInit(String str) {
        if (this.loading_panel == null) {
            this.loading_panel = (LinearLayout) this.act.findViewById(R.id.linLay_loading_panel);
            this.myProgressBar = (ProgressBar) this.act.findViewById(R.id.progressBarLoading);
            this.tvStatus = (TextView) this.act.findViewById(R.id.tv_statusLoading);
        }
        this.loading_panel.setVisibility(0);
        this.tvStatus.setText(str);
        this.myProgressBar.setProgress(0);
    }
}
