package app.sakina.reader.core;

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
import app.sakina.reader.ReaderApp;
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.services.RecitationService;

public class ListRecitationController {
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
    View.OnClickListener onPlayerClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            switch (view.getId()) {
                case R.id.mp_back /* 2131296724 */:
                    ListRecitationController.this.setPlayerNewState(5);
                    break;
                case R.id.mp_next /* 2131296734 */:
                    ListRecitationController.this.setPlayerNewState(4);
                    break;
                case R.id.mp_play_pause /* 2131296736 */:
                    ListRecitationController.this.setPlayerNewState(7);
                    break;
                case R.id.mp_setting /* 2131296744 */:
                    Intent intent = new Intent();
                    intent.setClass(ListRecitationController.this.act, AudioDialogActivity.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, ListRecitationController.PREF_AUDIO_LISTMiX);
                    ListRecitationController.this.act.startActivity(intent);
                    break;
                case R.id.mp_stop /* 2131296747 */:
                    ListRecitationController.this.setPlayerNewState(6);
                    break;
            }
        }
    };
    boolean isBoundPlayService = false;
    private ServiceConnection sConn = new ServiceConnection() {
        @Override
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            AppLog.d(BookmarksDb.LOG_TAG, "ListMiX Player !!!!!!onServiceConnected!!");
            ListRecitationController playQuran_ListMiX = ListRecitationController.this;
            playQuran_ListMiX.isBoundPlayService = true;
            playQuran_ListMiX.broadcast_Connection();
            ListRecitationController playQuran_ListMiX2 = ListRecitationController.this;
            playQuran_ListMiX2.resumePlayerSD(playQuran_ListMiX2.nomerSuriInt, ListRecitationController.this.nomerAyaPlayer);
            ListRecitationController.this.playerLayoutInt();
        }

        @Override
        public void onServiceDisconnected(ComponentName componentName) {
            AppLog.d(BookmarksDb.LOG_TAG, "ListMiX Player !!!!!!!!!!!!!onServiceDisconnected!!");
            ListRecitationController.this.isBoundPlayService = false;
        }
    };

    public interface AudioLink {
        void audioBottom_Next(int i);

        void audioBottom_Previous(int i);

        void audioError(int i);

        void audioNextStep(int i, int i2, int i3);

        void audioStop(int i, int i2);
    }

    public ListRecitationController(Activity activity, int i, int i2, AudioLink audioLink) {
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
        Intent putExtra = new Intent(this.act, (Class<?>) RecitationService.class).putExtra("MP_NEW_STATE", 100).putExtra("posSura", this.nomerSuriInt).putExtra("posAya", i).putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_AUDIO_LISTMiX);
        if (Build.VERSION.SDK_INT >= 26) {
            this.act.startForegroundService(putExtra);
        } else {
            this.act.startService(putExtra);
        }
        playerLayoutInt();
        bindServicePlayer();
    }

    public void setPlayerNewState(int i) {
        Intent putExtra = new Intent(this.act, (Class<?>) RecitationService.class).putExtra("MP_NEW_STATE", i);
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
            AppLog.d(AppLog.MY_LOGS, "LIST MIX resumePlayerSD()--> resumePlayer " + i + "," + i2);
            Intent putExtra = new Intent(this.act, (Class<?>) RecitationService.class).putExtra("MP_NEW_STATE", 20).putExtra("posSura", this.nomerSuriInt).putExtra("posAya", i2).putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_AUDIO_LISTMiX);
            if (Build.VERSION.SDK_INT >= 26) {
                this.act.startForegroundService(putExtra);
            } else {
                this.act.startService(putExtra);
            }
        }
    }

    public void state_PLAY() {
        AppLog.d(BookmarksDb.LOG_TAG, "ListMix state_PLAY");
        LinearLayout linearLayout = this.player_panel;
        if (linearLayout == null) {
            return;
        }
        linearLayout.setVisibility(0);
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_pause);
    }

    public void state_PAUSE() {
        AppLog.d(BookmarksDb.LOG_TAG, "ListMix state_PAUSE");
        if (this.player_panel == null) {
            return;
        }
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
    }

    public void playerLayoutInt() {
        if (this.player_panel == null) {
            this.player_panel = (LinearLayout) this.act.findViewById(R.id.linLay_player_panel);
            bottomsPlayer();
        }
        this.player_panel.setVisibility(0);
    }

    public void bindServicePlayer() {
        AppLog.d(BookmarksDb.LOG_TAG, "ListMiX Player !!!!!!bindServicePlayer ПРОВЕРКА");
        this.intentBind = new Intent("app.sakina.reader.services.RecitationService");
        this.act.bindService(new Intent(this.act, (Class<?>) RecitationService.class), this.sConn, 0);
    }

    public void broadcast_Connection() {
        this.br = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int intExtra2 = intent.getIntExtra("result", 0);
                if (intExtra == 1) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ListMiX MP_STATE_PLAYING");
                    ListRecitationController.this.state_PLAY();
                }
                if (intExtra == 2) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ListMiX MP_STATE_PAUSING");
                    ListRecitationController.this.state_PAUSE();
                }
                if (intExtra == 9) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ListMiX MP_STATE_END");
                    ListRecitationController.this.state_PAUSE();
                    ListRecitationController.this.link_UI.audioStop(intent.getIntExtra(RecitationService.BR_RESULT_TWO, 0), ListRecitationController.this.nomerAyaPlayer);
                }
                if (intExtra == 4) {
                    ListRecitationController.this.link_UI.audioBottom_Next(intExtra2);
                }
                if (intExtra == 21 && (ListRecitationController.this.act.getApplication() instanceof ReaderApp) && ((ReaderApp) ListRecitationController.this.act.getApplication()).listMiX != null) {
                    ((ReaderApp) ListRecitationController.this.act.getApplication()).listMiX.someEvent(intExtra2, 1);
                }
                if (intExtra == 5) {
                    ListRecitationController.this.link_UI.audioBottom_Previous(intExtra2);
                }
                if (intExtra == 6) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ListMiX MP_PUSH_STOP");
                    ListRecitationController.this.unBindService();
                    ListRecitationController.this.player_panel.setVisibility(8);
                    ListRecitationController.this.link_UI.audioStop(intent.getIntExtra(RecitationService.BR_RESULT_TWO, 0), ListRecitationController.this.nomerAyaPlayer);
                    ListRecitationController.this.hideLoadingMenu();
                }
                if (intExtra == 22) {
                    ListRecitationController.this.link_UI.audioError(0);
                }
                if (intExtra == 12) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ListMiX MP_UI_HIDE_PLAY_PANEL");
                    ListRecitationController.this.player_panel.setVisibility(8);
                }
                if (intExtra == 11) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ListMiX MP_UI_NEXT_STEP");
                    ListRecitationController.this.link_UI.audioNextStep(intent.getIntExtra("MP_TEXT_PLAYING", 1), intent.getIntExtra(RecitationService.BR_RESULT_TWO, 0), intExtra2);
                }
                if (intExtra == 700) {
                    ListRecitationController.this.loadingPanelInit(intent.getStringExtra("message"));
                }
                if (intExtra == 701) {
                    ListRecitationController.this.downloawdingInitUI();
                    AppLog.d(BookmarksDb.LOG_TAG, " UI set Progress Result - " + intExtra2);
                    ListRecitationController.this.myProgressBar.setProgress(intExtra2);
                }
                if (intExtra == 702) {
                    ListRecitationController.this.hideLoadingMenu();
                }
            }
        };
        this.act.registerReceiver(this.br, new IntentFilter("app.sakina.reader.services.Quran_Audio_Service_BROADCAST"));
    }

    public void hideLoadingMenu() {
        downloawdingInitUI();
        this.loading_panel.setVisibility(8);
    }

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
        AppLog.d(BookmarksDb.LOG_TAG, "ListMiX unBindService()");
        if (this.isBoundPlayService) {
            AppLog.d(BookmarksDb.LOG_TAG, "ListMiX unBindService() ПРОШЕЛ БУДЕТ ОТКЛЮЧАТЬ");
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
