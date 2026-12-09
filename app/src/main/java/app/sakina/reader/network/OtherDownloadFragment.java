package app.sakina.reader.network;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.IBinder;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ProgressBar;
import android.widget.Spinner;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.services.ExtraAudioService;

public class OtherDownloadFragment extends Fragment {
    public static final String MAX = "maxfiles";
    public static final String PARAM_RESULT = "result";
    BroadcastReceiver br;
    Button btQuranLoad;
    Intent intent;
    private boolean isDownloading;
    private int maxFiles;
    Spinner musChoose;
    int numVersion;
    ProgressBar progBarUnzip;
    ServiceConnection sConn;
    TextView tvStatus;
    final int TASK1_CODE = 1;
    final int TASK2_CODE = 2;
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    boolean bound = false;
    String BROADCAST_ACTION = ExtraAudioService.BROADCAST_ACTION;
    boolean isUInoSet = true;
    View.OnClickListener dowload_ClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            if (OtherDownloadFragment.this.isDownloading) {
                OtherDownloadFragment otherDownloadFragment = OtherDownloadFragment.this;
                otherDownloadFragment.intent = new Intent(otherDownloadFragment.getActivity(), (Class<?>) ExtraAudioService.class).putExtra("stop", "stop");
                OtherDownloadFragment.this.getActivity().startService(OtherDownloadFragment.this.intent);
                OtherDownloadFragment.this.isDownloading = false;
                OtherDownloadFragment.this.setDowloadStopUI();
                AppLog.d(BookmarksDb.LOG_TAG, "dowload_ClickListener   stop ");
                return;
            }
            OtherDownloadFragment otherDownloadFragment2 = OtherDownloadFragment.this;
            otherDownloadFragment2.intent = new Intent(otherDownloadFragment2.getActivity(), (Class<?>) ExtraAudioService.class).putExtra("version", OtherDownloadFragment.this.musChoose.getSelectedItemPosition() + 1);
            OtherDownloadFragment.this.getActivity().startService(OtherDownloadFragment.this.intent);
            OtherDownloadFragment.this.setDownloadingUI();
            AppLog.d(BookmarksDb.LOG_TAG, "dowload_ClickListener   version ");
        }
    };

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.download_other_service, viewGroup, false);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.numVersion = arguments.getInt("version", -1);
        }
        AppLog.d(BookmarksDb.LOG_TAG, "OtherDownloadFragment numVersion= " + this.numVersion);
        this.tvStatus = (TextView) inflate.findViewById(R.id.tvStatusPng);
        this.progBarUnzip = (ProgressBar) inflate.findViewById(R.id.pbDownload);
        this.progBarUnzip.setMax(604);
        this.musChoose = (Spinner) inflate.findViewById(R.id.spinner);
        this.musChoose.setSelection(this.numVersion - 1);
        this.btQuranLoad = (Button) inflate.findViewById(R.id.bt_quranLoad);
        this.btQuranLoad.setOnClickListener(this.dowload_ClickListener);
        this.btQuranLoad.setEnabled(true);
        this.br = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("task", 0);
                int intExtra2 = intent.getIntExtra("status", 0);
                AppLog.d(BookmarksDb.LOG_TAG, "onReceive: task = " + intExtra + ", status = " + intExtra2);
                if (intExtra2 == 333) {
                    OtherDownloadFragment.this.isDownloading = true;
                    OtherDownloadFragment.this.setDownloadingUI();
                }
                if (intExtra2 == 444) {
                    OtherDownloadFragment.this.progBarUnzip.setMax(intent.getIntExtra(OtherDownloadFragment.MAX, 0));
                    OtherDownloadFragment.this.progBarUnzip.setProgress(intent.getIntExtra("result", 0));
                    OtherDownloadFragment.this.isDownloading = true;
                    OtherDownloadFragment.this.setDownloadingUI();
                }
                if (intExtra2 == 555) {
                    OtherDownloadFragment.this.tvStatus.setText("Загрузка Окончена");
                    OtherDownloadFragment.this.btQuranLoad.setText("Скачать");
                    OtherDownloadFragment otherDownloadFragment = OtherDownloadFragment.this;
                    otherDownloadFragment.isUInoSet = true;
                    otherDownloadFragment.isDownloading = false;
                }
            }
        };
        getActivity().registerReceiver(this.br, new IntentFilter(this.BROADCAST_ACTION));
        this.sConn = new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                AppLog.d(BookmarksDb.LOG_TAG, "Other_Audio_Broadcast_Service onServiceConnected");
                OtherDownloadFragment.this.bound = true;
            }

            @Override
            public void onServiceDisconnected(ComponentName componentName) {
                AppLog.d(BookmarksDb.LOG_TAG, "Other_Audio_Broadcast_Service onServiceDisconnected");
                OtherDownloadFragment.this.bound = false;
            }
        };
        getActivity().bindService(new Intent(getActivity(), (Class<?>) ExtraAudioService.class), this.sConn, 0);
        return inflate;
    }

    public void setDownloadingUI() {
        if (this.isDownloading && this.isUInoSet) {
            this.tvStatus.setText("Идет загрузка Аудио");
            this.btQuranLoad.setText("Прервать");
            this.isUInoSet = false;
        }
    }

    public void setDowloadStopUI() {
        this.tvStatus.setText("Загрузка остановлена");
        this.btQuranLoad.setText("Скачать");
        this.isUInoSet = true;
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        getActivity().unbindService(this.sConn);
        getActivity().unregisterReceiver(this.br);
    }

    @Override
    public void onPause() {
        super.onPause();
    }

    @Override
    public void onResume() {
        super.onResume();
    }

    @Override
    public void onStart() {
        super.onStart();
    }

    @Override
    public void onStop() {
        super.onStop();
    }
}
