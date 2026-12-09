package ing.galgaev.quran.dialog;

import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ProgressBar;
import androidx.fragment.app.DialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.download.DownloadInetFile;
import ing.galgaev.quran.intrface.DownloadSteps;

/* loaded from: classes.dex */
public class DialogDowloadProgress extends DialogFragment implements DownloadSteps {
    String db_URL;
    String db_name;
    private boolean isZip;
    String localPath;
    String pref_key;
    ProgressBar progressBar;

    static DialogDowloadProgress newInstance(boolean z, String... strArr) {
        DialogDowloadProgress dialogDowloadProgress = new DialogDowloadProgress();
        Bundle bundle = new Bundle();
        bundle.putBoolean(DialogMushaf.DIALOG_PROGRESS_ZIP_FILE, z);
        bundle.putString(DialogMushaf.DIALOG_PROGRESS_TXT_KEY_TYPE, strArr[0]);
        bundle.putString(DialogMushaf.DIALOG_PROGRESS_DB_TXT, strArr[1]);
        bundle.putString(DialogMushaf.DIALOG_PROGRESS_URL, strArr[2]);
        bundle.putString(DialogMushaf.DIALOG_PROGRESS_LOCAL_PATH, strArr[3]);
        dialogDowloadProgress.setArguments(bundle);
        return dialogDowloadProgress;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.db_name = getArguments().getString(DialogMushaf.DIALOG_PROGRESS_DB_TXT);
        this.pref_key = getArguments().getString(DialogMushaf.DIALOG_PROGRESS_TXT_KEY_TYPE);
        this.isZip = getArguments().getBoolean(DialogMushaf.DIALOG_PROGRESS_ZIP_FILE);
        this.db_URL = getArguments().getString(DialogMushaf.DIALOG_PROGRESS_URL);
        this.localPath = getArguments().getString(DialogMushaf.DIALOG_PROGRESS_LOCAL_PATH);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().getWindow().requestFeature(1);
        View inflate = layoutInflater.inflate(R.layout.dialog_dowload_progress, viewGroup, true);
        this.progressBar = (ProgressBar) inflate.findViewById(R.id.progress_bar_loading);
        DownloadInetFile downloadInetFile = new DownloadInetFile(getActivity(), this.localPath, Boolean.valueOf(this.isZip));
        downloadInetFile.setDownloadListner(this);
        downloadInetFile.execute(this.db_URL);
        return inflate;
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onDowloadComplite(Integer num) {
        Intent intent = new Intent();
        intent.putExtra(DialogMushaf.DIALOG_PROGRESS_DB_TXT, this.db_name);
        intent.putExtra(DialogMushaf.DIALOG_PROGRESS_TXT_KEY_TYPE, this.pref_key);
        getTargetFragment().onActivityResult(getTargetRequestCode(), -1, intent);
        dismissAllowingStateLoss();
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onProgress(Long... lArr) {
        Log.d(Log.MY_LOGS, " ПРОГРЕСС  " + lArr[0]);
        this.progressBar.setProgress((int) lArr[0].longValue());
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onCancelled() {
        Intent intent = new Intent();
        intent.putExtra(DialogMushaf.DIALOG_PROGRESS_DB_TXT, this.db_name);
        getTargetFragment().onActivityResult(getTargetRequestCode(), 0, intent);
    }
}
