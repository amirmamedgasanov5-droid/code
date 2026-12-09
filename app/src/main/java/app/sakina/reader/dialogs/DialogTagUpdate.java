package app.sakina.reader.dialogs;

import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import androidx.appcompat.app.AppCompatDialogFragment;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;

public class DialogTagUpdate extends AppCompatDialogFragment implements View.OnClickListener {
    public static final String KEY_ID_NAME = "id_tag";
    public static final String KEY_NEW_NAME = "new_tag";
    public static final String KEY_OLD_NAME = "old_tag";
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    EditText edTextComment;
    int id;
    String oldName;

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        Bundle arguments = getArguments();
        this.id = arguments.getInt(KEY_ID_NAME, -1);
        this.oldName = arguments.getString(KEY_OLD_NAME);
        getDialog().setTitle("Новое название");
        View inflate = layoutInflater.inflate(R.layout.dialog_tag_update, viewGroup, false);
        this.edTextComment = (EditText) inflate.findViewById(R.id.et_update);
        this.edTextComment.setText(this.oldName);
        ((Button) inflate.findViewById(R.id.btnUpdate)).setOnClickListener(this);
        return inflate;
    }

    @Override
    public void onClick(View view) {
        if (view.getId() != R.id.btnUpdate) {
            return;
        }
        Intent intent = new Intent();
        intent.putExtra("new_tag", this.edTextComment.getText().toString());
        intent.putExtra(KEY_ID_NAME, this.id);
        getTargetFragment().onActivityResult(getTargetRequestCode(), -1, intent);
        dismiss();
    }

    @Override
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        AppLog.d(BookmarksDb.LOG_TAG, "DialogTagUpdate: onCancel");
    }
}
