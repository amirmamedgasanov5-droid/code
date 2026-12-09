package ing.galgaev.quran.dialog;

import android.app.Dialog;
import android.app.ProgressDialog;
import android.os.Bundle;
import androidx.fragment.app.DialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.database.DB_Local_Timings;
import ing.galgaev.quran.intrface.UnzipSteps;

/* loaded from: classes.dex */
public class DialogExtractProgress extends DialogFragment implements UnzipSteps {
    ProgressDialog dialog;

    public static DialogExtractProgress newInstance() {
        return new DialogExtractProgress();
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        this.dialog = new ProgressDialog(getActivity(), getTheme());
        this.dialog.setTitle(getString(R.string.msg_dialog_installing));
        this.dialog.setMessage(getString(R.string.msq_dialog_preparing_files));
        this.dialog.setIndeterminate(true);
        this.dialog.setProgressStyle(0);
        startUnzip();
        return this.dialog;
    }

    private void startUnzip() {
        new Thread(new Runnable() { // from class: ing.galgaev.quran.dialog.DialogExtractProgress.1
            @Override // java.lang.Runnable
            public void run() {
                Log.d(DB_GBookmarks.LOG_TAG, "ПЕРВОНАЧАЛЬНОЕ КОПИРОВАНИЕ БАЗ ИЗ АССЕТ");
                new DB_Local_Timings(DialogExtractProgress.this.getActivity()).checkAndOpen(DialogExtractProgress.this);
            }
        }).start();
    }

    @Override // ing.galgaev.quran.intrface.UnzipSteps
    public void onStartUnzip(int i) {
        this.dialog.setMax(i);
    }

    @Override // ing.galgaev.quran.intrface.UnzipSteps
    public void onProgressUnzip(Integer... numArr) {
        this.dialog.setProgress(numArr[0].intValue());
    }

    @Override // ing.galgaev.quran.intrface.UnzipSteps
    public void onUnzipComplite() {
        getActivity().runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.dialog.DialogExtractProgress.2
            @Override // java.lang.Runnable
            public void run() {
                DialogExtractProgress.this.dismissAllowingStateLoss();
            }
        });
    }
}
