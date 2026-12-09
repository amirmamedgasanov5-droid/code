package app.sakina.reader.network;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.IBinder;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.services.AyahImageService;

public class QuranAyahDownloadFragment extends Fragment {
    public static final String PARAM_RESULT = "result";
    BroadcastReceiver br;
    Button btQuranLoad;
    Intent intent;
    ProgressBar progBarDownload;
    ProgressBar progBarUnzip;
    ServiceConnection sConn;
    TextView tvStatus;
    final int TASK1_CODE = 1;
    final int TASK2_CODE = 2;
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    boolean bound = false;
    public final String BROADCAST_ACTION = "app.sakina.reader.services.pngService_Broadcast";
    View.OnClickListener dowload_ClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            QuranAyahDownloadFragment quranAyaDownloadFragment = QuranAyahDownloadFragment.this;
            quranAyaDownloadFragment.intent = new Intent(quranAyaDownloadFragment.getActivity(), (Class<?>) AyahImageService.class).putExtra("task", 1);
            QuranAyahDownloadFragment.this.getActivity().startService(QuranAyahDownloadFragment.this.intent);
        }
    };

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.quran_download_png_aya_service, viewGroup, false);
        this.tvStatus = (TextView) inflate.findViewById(R.id.tvStatusPng);
        this.progBarDownload = (ProgressBar) inflate.findViewById(R.id.pbDownload);
        this.progBarUnzip = (ProgressBar) inflate.findViewById(R.id.pbUnzip);
        this.btQuranLoad = (Button) inflate.findViewById(R.id.bt_quranLoad);
        this.btQuranLoad.setOnClickListener(this.dowload_ClickListener);
        this.btQuranLoad.setEnabled(true);
        this.br = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("task", 0);
                int intExtra2 = intent.getIntExtra("status", 0);
                if (intExtra2 == 333) {
                    if (intExtra == 1) {
                        QuranAyahDownloadFragment.this.tvStatus.setText("Загрузка Графических файлов");
                        QuranAyahDownloadFragment.this.btQuranLoad.setEnabled(false);
                    } else if (intExtra == 2) {
                        QuranAyahDownloadFragment.this.tvStatus.setText("Распаковка Архива");
                    }
                }
                if (intExtra2 == 444) {
                    int intExtra3 = intent.getIntExtra("result", 0);
                    if (intExtra == 1) {
                        QuranAyahDownloadFragment.this.progBarDownload.setProgress(intExtra3);
                    } else if (intExtra == 2) {
                        QuranAyahDownloadFragment.this.progBarUnzip.setMax(intent.getIntExtra("zipSize", 0));
                        QuranAyahDownloadFragment.this.progBarUnzip.setProgress(intExtra3);
                    }
                }
                if (intExtra2 == 555) {
                    if (intExtra == 1) {
                        QuranAyahDownloadFragment.this.tvStatus.setText("Загрузка Графических файлов Окончена");
                    } else {
                        if (intExtra != 2) {
                            return;
                        }
                        QuranAyahDownloadFragment.this.tvStatus.setText("Графические файлы Установлены");
                        prefEdit(QuranAyahDownloadFragment.this.getActivity().getSharedPreferences("pref_Quran_Zubri", 0));
                        prefEdit(PreferenceManager.getDefaultSharedPreferences(QuranAyahDownloadFragment.this.getActivity()));
                    }
                }
            }

            private void prefEdit(SharedPreferences sharedPreferences) {
                SharedPreferences.Editor edit = sharedPreferences.edit();
                edit.putBoolean(SettingsVisibility.PNG_AYA_VIS, true);
                edit.commit();
            }
        };
        getActivity().registerReceiver(this.br, new IntentFilter("app.sakina.reader.services.pngService_Broadcast"));
        this.sConn = new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                AppLog.d(BookmarksDb.LOG_TAG, "QuranPngDownloadServ_Activity onServiceConnected");
                QuranAyahDownloadFragment quranAyaDownloadFragment = QuranAyahDownloadFragment.this;
                quranAyaDownloadFragment.bound = true;
                quranAyaDownloadFragment.btQuranLoad.setEnabled(false);
            }

            @Override
            public void onServiceDisconnected(ComponentName componentName) {
                AppLog.d(BookmarksDb.LOG_TAG, "QuranPngDownloadServ_Activity onServiceDisconnected");
                QuranAyahDownloadFragment.this.bound = false;
            }
        };
        getActivity().bindService(new Intent(getActivity(), (Class<?>) AyahImageService.class), this.sConn, 0);
        return inflate;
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
