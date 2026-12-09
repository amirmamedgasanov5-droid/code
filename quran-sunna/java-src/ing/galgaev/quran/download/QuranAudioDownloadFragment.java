package ing.galgaev.quran.download;

import android.app.DialogFragment;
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
import android.text.method.ScrollingMovementMethod;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ProgressBar;
import android.widget.RadioGroup;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogChooseDownloadSura;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.Audio_everyAya_Service;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class QuranAudioDownloadFragment extends Fragment {
    public static final String PARAM_RESULT = "result";
    BroadcastReceiver br;
    Button btQuranLoad;
    Button btSelectSurs;
    CheckBox cbCheckOnLine;
    String chtec;
    DialogFragment dlgChooseSura;
    int fileType;
    Intent intent;
    boolean isBezInterval;
    ProgressBar progressALL;
    ProgressBar progressFile;
    RadioGroup rb;
    ServiceConnection sConn;
    SharedPreferences sPref;
    Spinner spinner;
    ArrayList<Integer> suriNaZakachku;
    TextView tvKachaem;
    TextView tv_all;
    TextView tv_log;
    TextView tv_now;
    StringBuilder logBuilder = new StringBuilder();
    final int TASK1_CODE = 1;
    final int TASK2_CODE = 2;
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    boolean bound = false;
    boolean keyStaticData = true;
    public final String BROADCAST_ACTION = "ing.galgaev.quran.service.declamationDownload_Service";
    private int chteci_ChoossingModeValueArray_ID = R.array.chteci_value;
    int indxFirstChtec = -1;
    int AYA = 0;
    int SURA = 1;
    int TRANSLATES = 100;
    RadioGroup.OnCheckedChangeListener radioGroupListner = new RadioGroup.OnCheckedChangeListener() { // from class: ing.galgaev.quran.download.QuranAudioDownloadFragment.1
        @Override // android.widget.RadioGroup.OnCheckedChangeListener
        public void onCheckedChanged(RadioGroup radioGroup, int i) {
            switch (i) {
                case R.id.rBt_Bezinterval /* 2131296822 */:
                    QuranAudioDownloadFragment.this.setModeBezinterval();
                    break;
                case R.id.rBt_Interval /* 2131296823 */:
                    QuranAudioDownloadFragment.this.setModeInterval();
                    break;
                case R.id.rBt_Translate /* 2131296824 */:
                    QuranAudioDownloadFragment.this.setModeTranslates();
                    break;
            }
        }
    };
    View.OnClickListener dowload_ClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.download.QuranAudioDownloadFragment.4
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (QuranAudioDownloadFragment.this.suriNaZakachku != null && QuranAudioDownloadFragment.this.suriNaZakachku.size() == 0) {
                Toast.makeText(QuranAudioDownloadFragment.this.getActivity(), "Выберите суры", 1).show();
                return;
            }
            int selectedItemPosition = QuranAudioDownloadFragment.this.spinner.getSelectedItemPosition();
            String[] stringArray = QuranAudioDownloadFragment.this.getResources().getStringArray(QuranAudioDownloadFragment.this.chteci_ChoossingModeValueArray_ID);
            QuranAudioDownloadFragment quranAudioDownloadFragment = QuranAudioDownloadFragment.this;
            quranAudioDownloadFragment.chtec = stringArray[selectedItemPosition];
            Log.d(DB_GBookmarks.LOG_TAG, quranAudioDownloadFragment.chtec);
            QuranAudioDownloadFragment quranAudioDownloadFragment2 = QuranAudioDownloadFragment.this;
            quranAudioDownloadFragment2.keyStaticData = true;
            if (quranAudioDownloadFragment2.fileType >= QuranAudioDownloadFragment.this.TRANSLATES) {
                if (selectedItemPosition == 0) {
                    QuranAudioDownloadFragment.this.fileType = 102;
                } else if (selectedItemPosition == 1) {
                    QuranAudioDownloadFragment.this.fileType = 103;
                } else if (selectedItemPosition == 2) {
                    QuranAudioDownloadFragment.this.fileType = 104;
                } else if (selectedItemPosition == 3) {
                    QuranAudioDownloadFragment quranAudioDownloadFragment3 = QuranAudioDownloadFragment.this;
                    quranAudioDownloadFragment3.fileType = 105;
                    new VaiToast(quranAudioDownloadFragment3.getActivity(), "Недоступно - В разработке", 17, 1);
                    return;
                }
            }
            Log.d(DB_GBookmarks.LOG_TAG, "ЗАПУСК СЕРВИСА Тип фала" + QuranAudioDownloadFragment.this.fileType + " ; позиция " + selectedItemPosition + " ; на зачаку " + QuranAudioDownloadFragment.this.suriNaZakachku.get(0));
            QuranAudioDownloadFragment quranAudioDownloadFragment4 = QuranAudioDownloadFragment.this;
            quranAudioDownloadFragment4.intent = new Intent(quranAudioDownloadFragment4.getActivity(), (Class<?>) Audio_everyAya_Service.class).putIntegerArrayListExtra("sursNums", QuranAudioDownloadFragment.this.suriNaZakachku).putExtra("chtec", QuranAudioDownloadFragment.this.chtec).putExtra("fileType", QuranAudioDownloadFragment.this.fileType).putExtra("onLineCheck", QuranAudioDownloadFragment.this.cbCheckOnLine.isChecked());
            QuranAudioDownloadFragment.this.getActivity().startService(QuranAudioDownloadFragment.this.intent);
            SharedPreferences.Editor edit = QuranAudioDownloadFragment.this.sPref.edit();
            edit.putBoolean(AudioDlg_Activity.AUTO_INTERVAL_CHTEC, false);
            if (QuranAudioDownloadFragment.this.fileType == QuranAudioDownloadFragment.this.AYA) {
                edit.putBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, false);
                edit.putString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, QuranAudioDownloadFragment.this.chtec);
                edit.putInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, selectedItemPosition);
            } else if (QuranAudioDownloadFragment.this.fileType == QuranAudioDownloadFragment.this.SURA) {
                edit.putBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, true);
                edit.putString(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL, QuranAudioDownloadFragment.this.chtec);
                edit.putInt(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL_INDX, selectedItemPosition);
            }
            edit.commit();
            QuranAudioDownloadFragment.this.btQuranLoad.setEnabled(false);
            QuranAudioDownloadFragment.this.logBuilder.setLength(0);
        }
    };
    View.OnClickListener chooseSurs_ClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.download.QuranAudioDownloadFragment.5
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            QuranAudioDownloadFragment.this.dlgChooseSura.show(QuranAudioDownloadFragment.this.getActivity().getFragmentManager(), "dlgChooseSura");
        }
    };

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.quran_download_audio, viewGroup, false);
        this.sPref = PreferenceManager.getDefaultSharedPreferences(getActivity());
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.isBezInterval = arguments.getBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, false);
            this.indxFirstChtec = arguments.getInt("indxChtec", -1);
        }
        this.spinner = (Spinner) inflate.findViewById(R.id.spinAllQuran);
        this.rb = (RadioGroup) inflate.findViewById(R.id.rGroup_ModeChoose);
        this.tvKachaem = (TextView) inflate.findViewById(R.id.tvChtoKachat);
        this.progressFile = (ProgressBar) inflate.findViewById(R.id.pbDownload);
        this.progressALL = (ProgressBar) inflate.findViewById(R.id.pbUnzip);
        this.btQuranLoad = (Button) inflate.findViewById(R.id.bt_quranLoad);
        this.btQuranLoad.setOnClickListener(this.dowload_ClickListener);
        this.btSelectSurs = (Button) inflate.findViewById(R.id.btChooseSurs);
        this.btSelectSurs.setOnClickListener(this.chooseSurs_ClickListener);
        this.tv_now = (TextView) inflate.findViewById(R.id.tvNowLoaded);
        this.tv_all = (TextView) inflate.findViewById(R.id.tvAllLoad);
        this.tv_log = (TextView) inflate.findViewById(R.id.download_infa);
        this.tv_log.setMovementMethod(new ScrollingMovementMethod());
        this.cbCheckOnLine = (CheckBox) inflate.findViewById(R.id.cbBrokenCheckInternet);
        startSetRadioGroup();
        this.dlgChooseSura = new DialogChooseDownloadSura();
        mainConnection();
        return inflate;
    }

    private void startSetRadioGroup() {
        if (this.isBezInterval) {
            this.rb.check(R.id.rBt_Bezinterval);
            setModeBezinterval();
        } else {
            this.rb.check(R.id.rBt_Interval);
        }
        this.rb.setOnCheckedChangeListener(this.radioGroupListner);
        int i = this.indxFirstChtec;
        if (i != -1) {
            this.spinner.setSelection(i);
            this.indxFirstChtec = -1;
            ArrayList<Integer> arrayList = new ArrayList<>();
            arrayList.add(Integer.valueOf(this.sPref.getInt("lastSura", 1)));
            selectedSurs(arrayList);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setModeBezinterval() {
        Log.d(DB_GBookmarks.LOG_TAG, "rBt_Bezinterval");
        this.fileType = this.SURA;
        this.chteci_ChoossingModeValueArray_ID = R.array.chteci_value_bezinterval;
        setSpinnerNewList(R.array.chteci_timings_title_lv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setModeInterval() {
        Log.d(DB_GBookmarks.LOG_TAG, "rBt_Interval");
        this.fileType = this.AYA;
        this.chteci_ChoossingModeValueArray_ID = R.array.chteci_value;
        setSpinnerNewList(R.array.chteci_title_lv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setModeTranslates() {
        Log.d(DB_GBookmarks.LOG_TAG, "rBt_Translate");
        this.fileType = this.TRANSLATES;
        this.chteci_ChoossingModeValueArray_ID = R.array.chteci_value_translates;
        setSpinnerNewList(R.array.chteci_title_translates);
    }

    void setSpinnerNewList(int i) {
        Log.d(DB_GBookmarks.LOG_TAG, "spinner spinner.setAdapter(adapter)");
        this.spinner.setEnabled(true);
        ArrayAdapter<CharSequence> createFromResource = ArrayAdapter.createFromResource(getActivity(), i, android.R.layout.simple_spinner_item);
        createFromResource.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        this.spinner.setAdapter((SpinnerAdapter) createFromResource);
    }

    private void mainConnection() {
        this.br = new BroadcastReceiver() { // from class: ing.galgaev.quran.download.QuranAudioDownloadFragment.2
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                String str;
                int intExtra = intent.getIntExtra("status", 0);
                int intExtra2 = intent.getIntExtra("result", 0);
                String stringExtra = intent.getStringExtra("message");
                if (QuranAudioDownloadFragment.this.keyStaticData) {
                    QuranAudioDownloadFragment.this.keyStaticData = false;
                    int[] intArrayExtra = intent.getIntArrayExtra("staticData");
                    str = "Идет загрузка Аудио файлов";
                    QuranAudioDownloadFragment.this.btQuranLoad.setEnabled(false);
                    QuranAudioDownloadFragment.this.btSelectSurs.setEnabled(false);
                    QuranAudioDownloadFragment.this.tvKachaem.setText("Идет загрузка Аудио файлов");
                    QuranAudioDownloadFragment.this.progressALL.setMax(intArrayExtra[0]);
                    QuranAudioDownloadFragment.this.tv_all.setText("Всего: " + intArrayExtra[0]);
                } else {
                    str = "";
                }
                if (intExtra == 333) {
                    QuranAudioDownloadFragment.this.progressFile.setProgress(intExtra2);
                }
                if (intExtra == 444) {
                    QuranAudioDownloadFragment.this.progressALL.setProgress(intExtra2);
                    if (QuranAudioDownloadFragment.this.fileType == QuranAudioDownloadFragment.this.AYA) {
                        str = intExtra2 + " Аят";
                    } else if (QuranAudioDownloadFragment.this.fileType == QuranAudioDownloadFragment.this.SURA) {
                        str = intExtra2 + " Сура";
                    }
                    QuranAudioDownloadFragment.this.tv_now.setText(str);
                }
                if (intExtra == 555) {
                    QuranAudioDownloadFragment.this.btQuranLoad.setEnabled(true);
                    QuranAudioDownloadFragment.this.btSelectSurs.setEnabled(true);
                    QuranAudioDownloadFragment.this.tvKachaem.setText(stringExtra);
                }
                if (intExtra == 999) {
                    QuranAudioDownloadFragment.this.tv_now.setText(stringExtra);
                }
                if (intExtra == 1000) {
                    try {
                        QuranAudioDownloadFragment.this.logAdd(stringExtra);
                        QuranAudioDownloadFragment.this.tv_log.setText(QuranAudioDownloadFragment.this.logBuilder.toString());
                    } catch (Error unused) {
                        new VaiToast(QuranAudioDownloadFragment.this.getActivity(), "Ошибка не могу вывести лог закачки", 17, 20, 0);
                    }
                }
            }
        };
        getActivity().registerReceiver(this.br, new IntentFilter("ing.galgaev.quran.service.declamationDownload_Service"));
        this.sConn = new ServiceConnection() { // from class: ing.galgaev.quran.download.QuranAudioDownloadFragment.3
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                Log.d(DB_GBookmarks.LOG_TAG, "Audio_everyAya_Service onServiceConnected");
                QuranAudioDownloadFragment.this.bound = true;
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                Log.d(DB_GBookmarks.LOG_TAG, "Audio_everyAya_Service onServiceDisconnected");
                QuranAudioDownloadFragment quranAudioDownloadFragment = QuranAudioDownloadFragment.this;
                quranAudioDownloadFragment.bound = false;
                quranAudioDownloadFragment.btQuranLoad.setEnabled(true);
            }
        };
        getActivity().bindService(new Intent(getActivity(), (Class<?>) Audio_everyAya_Service.class), this.sConn, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void logAdd(String str) {
        this.logBuilder.append("* " + str + "\n");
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
        this.keyStaticData = true;
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
    }

    public void selectedSurs(ArrayList<Integer> arrayList) {
        String str;
        this.suriNaZakachku = arrayList;
        int size = arrayList.size();
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < size; i++) {
            stringBuffer.append(arrayList.get(i));
            if (i != size - 1) {
                stringBuffer.append(", ");
            }
        }
        if (size == 114) {
            str = "Выбраны все - 114 сур";
        } else if (size > 1) {
            str = "Выбраны суры: " + stringBuffer.toString();
        } else if (size == 1) {
            str = "Выбрана сура - " + stringBuffer.toString();
        } else {
            str = null;
        }
        if (size > 0) {
            this.btQuranLoad.setEnabled(true);
        } else {
            this.btQuranLoad.setEnabled(false);
            str = "Ничего не выбрано!";
        }
        this.tvKachaem.setText(str);
    }
}
