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
import app.sakina.reader.services.PageImageService;

public class QuranPageDownloadFragment extends Fragment {
    public static final String PARAM_RESULT = "result";
    BroadcastReceiver br;
    Button btQuranLoad;
    Intent intent;
    private boolean isDownloading;
    Spinner musChoose;
    int numMushaf;
    ProgressBar progBarUnzip;
    ServiceConnection sConn;
    TextView tvStatus;
    final int TASK1_CODE = 1;
    final int TASK2_CODE = 2;
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    boolean bound = false;
    String BROADCAST_ACTION = PageImageService.BROADCAST_ACTION;
    boolean isUInoSet = true;
    View.OnClickListener dowload_ClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            if (QuranPageDownloadFragment.this.isDownloading) {
                QuranPageDownloadFragment quranPageDownloadFragment = QuranPageDownloadFragment.this;
                quranPageDownloadFragment.intent = new Intent(quranPageDownloadFragment.getActivity(), (Class<?>) PageImageService.class).putExtra("stop", "stop");
                QuranPageDownloadFragment.this.getActivity().startService(QuranPageDownloadFragment.this.intent);
                QuranPageDownloadFragment.this.isDownloading = false;
                QuranPageDownloadFragment.this.setDowloadStopUI();
                return;
            }
            QuranPageDownloadFragment quranPageDownloadFragment2 = QuranPageDownloadFragment.this;
            quranPageDownloadFragment2.intent = new Intent(quranPageDownloadFragment2.getActivity(), (Class<?>) PageImageService.class).putExtra(PageImageService.MUSHAF_EXTRA, QuranPageDownloadFragment.this.musChoose.getSelectedItemPosition() + 1);
            QuranPageDownloadFragment.this.getActivity().startService(QuranPageDownloadFragment.this.intent);
            QuranPageDownloadFragment.this.setDownloadingUI();
        }
    };

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.quran_download_png_page_service, viewGroup, false);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.numMushaf = arguments.getInt(PageImageService.MUSHAF_EXTRA, -1);
        }
        this.tvStatus = (TextView) inflate.findViewById(R.id.tvStatusPng);
        this.progBarUnzip = (ProgressBar) inflate.findViewById(R.id.pbDownload);
        this.progBarUnzip.setMax(604);
        this.musChoose = (Spinner) inflate.findViewById(R.id.spinner);
        this.musChoose.setSelection(this.numMushaf - 1);
        this.btQuranLoad = (Button) inflate.findViewById(R.id.bt_quranLoad);
        this.btQuranLoad.setOnClickListener(this.dowload_ClickListener);
        this.btQuranLoad.setEnabled(true);
        this.br = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                intent.getIntExtra("task", 0);
                int intExtra = intent.getIntExtra("status", 0);
                if (intExtra == 333) {
                    QuranPageDownloadFragment.this.isDownloading = true;
                    QuranPageDownloadFragment.this.setDownloadingUI();
                }
                if (intExtra == 444) {
                    QuranPageDownloadFragment.this.progBarUnzip.setProgress(intent.getIntExtra("result", 0));
                    QuranPageDownloadFragment.this.isDownloading = true;
                    QuranPageDownloadFragment.this.setDownloadingUI();
                }
                if (intExtra == 555) {
                    QuranPageDownloadFragment.this.tvStatus.setText("Загрузка Окончена");
                }
            }
        };
        getActivity().registerReceiver(this.br, new IntentFilter(this.BROADCAST_ACTION));
        this.sConn = new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                AppLog.d(BookmarksDb.LOG_TAG, "PNG_Paper_Service onServiceConnected");
                QuranPageDownloadFragment.this.bound = true;
            }

            @Override
            public void onServiceDisconnected(ComponentName componentName) {
                AppLog.d(BookmarksDb.LOG_TAG, "PNG_Paper_Service onServiceDisconnected");
                QuranPageDownloadFragment.this.bound = false;
            }
        };
        getActivity().bindService(new Intent(getActivity(), (Class<?>) PageImageService.class), this.sConn, 0);
        return inflate;
    }

    public void setDownloadingUI() {
        if (this.isDownloading && this.isUInoSet) {
            this.tvStatus.setText("Загрузка страниц Мусхафа");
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
