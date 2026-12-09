package app.sakina.reader.dialogs;

import android.app.Dialog;
import android.app.ProgressDialog;
import android.os.Bundle;
import androidx.fragment.app.DialogFragment;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.storage.TimingsDb;
import app.sakina.reader.contracts.UnzipSteps;

public class DialogExtractProgress extends DialogFragment implements UnzipSteps {
    ProgressDialog dialog;

    public static DialogExtractProgress newInstance() {
        return new DialogExtractProgress();
    }

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override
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
        new Thread(new Runnable() {
            @Override
            public void run() {
                AppLog.d(BookmarksDb.LOG_TAG, "ПЕРВОНАЧАЛЬНОЕ КОПИРОВАНИЕ БАЗ ИЗ АССЕТ");
                new TimingsDb(DialogExtractProgress.this.getActivity()).checkAndOpen(DialogExtractProgress.this);
            }
        }).start();
    }

    @Override
    public void onStartUnzip(int i) {
        this.dialog.setMax(i);
    }

    @Override
    public void onProgressUnzip(Integer... numArr) {
        this.dialog.setProgress(numArr[0].intValue());
    }

    @Override
    public void onUnzipComplite() {
        getActivity().runOnUiThread(new Runnable() {
            @Override
            public void run() {
                DialogExtractProgress.this.dismissAllowingStateLoss();
            }
        });
    }
}
