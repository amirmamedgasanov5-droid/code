package ing.galgaev.quran.download;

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
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.service.PNG_Aya_Broadcast_Service;

/* loaded from: classes.dex */
public class QuranAyaDownloadFragment extends Fragment {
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
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    boolean bound = false;
    public final String BROADCAST_ACTION = "ing.galgaev.quran.service.pngService_Broadcast";
    View.OnClickListener dowload_ClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.download.QuranAyaDownloadFragment.3
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            QuranAyaDownloadFragment quranAyaDownloadFragment = QuranAyaDownloadFragment.this;
            quranAyaDownloadFragment.intent = new Intent(quranAyaDownloadFragment.getActivity(), (Class<?>) PNG_Aya_Broadcast_Service.class).putExtra("task", 1);
            QuranAyaDownloadFragment.this.getActivity().startService(QuranAyaDownloadFragment.this.intent);
        }
    };

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.quran_download_png_aya_service, viewGroup, false);
        this.tvStatus = (TextView) inflate.findViewById(R.id.tvStatusPng);
        this.progBarDownload = (ProgressBar) inflate.findViewById(R.id.pbDownload);
        this.progBarUnzip = (ProgressBar) inflate.findViewById(R.id.pbUnzip);
        this.btQuranLoad = (Button) inflate.findViewById(R.id.bt_quranLoad);
        this.btQuranLoad.setOnClickListener(this.dowload_ClickListener);
        this.btQuranLoad.setEnabled(true);
        this.br = new BroadcastReceiver() { // from class: ing.galgaev.quran.download.QuranAyaDownloadFragment.1
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("task", 0);
                int intExtra2 = intent.getIntExtra("status", 0);
                if (intExtra2 == 333) {
                    if (intExtra == 1) {
                        QuranAyaDownloadFragment.this.tvStatus.setText("Загрузка Графических файлов");
                        QuranAyaDownloadFragment.this.btQuranLoad.setEnabled(false);
                    } else if (intExtra == 2) {
                        QuranAyaDownloadFragment.this.tvStatus.setText("Распаковка Архива");
                    }
                }
                if (intExtra2 == 444) {
                    int intExtra3 = intent.getIntExtra("result", 0);
                    if (intExtra == 1) {
                        QuranAyaDownloadFragment.this.progBarDownload.setProgress(intExtra3);
                    } else if (intExtra == 2) {
                        QuranAyaDownloadFragment.this.progBarUnzip.setMax(intent.getIntExtra("zipSize", 0));
                        QuranAyaDownloadFragment.this.progBarUnzip.setProgress(intExtra3);
                    }
                }
                if (intExtra2 == 555) {
                    if (intExtra == 1) {
                        QuranAyaDownloadFragment.this.tvStatus.setText("Загрузка Графических файлов Окончена");
                    } else {
                        if (intExtra != 2) {
                            return;
                        }
                        QuranAyaDownloadFragment.this.tvStatus.setText("Графические файлы Установлены");
                        prefEdit(QuranAyaDownloadFragment.this.getActivity().getSharedPreferences("pref_Quran_Zubri", 0));
                        prefEdit(PreferenceManager.getDefaultSharedPreferences(QuranAyaDownloadFragment.this.getActivity()));
                    }
                }
            }

            private void prefEdit(SharedPreferences sharedPreferences) {
                SharedPreferences.Editor edit = sharedPreferences.edit();
                edit.putBoolean(MenuF_Visibility.PNG_AYA_VIS, true);
                edit.commit();
            }
        };
        getActivity().registerReceiver(this.br, new IntentFilter("ing.galgaev.quran.service.pngService_Broadcast"));
        this.sConn = new ServiceConnection() { // from class: ing.galgaev.quran.download.QuranAyaDownloadFragment.2
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                Log.d(DB_GBookmarks.LOG_TAG, "QuranPngDownloadServ_Activity onServiceConnected");
                QuranAyaDownloadFragment quranAyaDownloadFragment = QuranAyaDownloadFragment.this;
                quranAyaDownloadFragment.bound = true;
                quranAyaDownloadFragment.btQuranLoad.setEnabled(false);
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                Log.d(DB_GBookmarks.LOG_TAG, "QuranPngDownloadServ_Activity onServiceDisconnected");
                QuranAyaDownloadFragment.this.bound = false;
            }
        };
        getActivity().bindService(new Intent(getActivity(), (Class<?>) PNG_Aya_Broadcast_Service.class), this.sConn, 0);
        return inflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        getActivity().unbindService(this.sConn);
        getActivity().unregisterReceiver(this.br);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
    }
}
