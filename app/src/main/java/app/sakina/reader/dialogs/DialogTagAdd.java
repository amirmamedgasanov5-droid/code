package app.sakina.reader.dialogs;

import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatDialogFragment;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;

public class DialogTagAdd extends AppCompatDialogFragment implements View.OnClickListener {
    public static final String KEY_NEW_NAME = "new_tag";
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    EditText edTextComment;

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Новая Группа");
        View inflate = layoutInflater.inflate(R.layout.dialog_tag_add, viewGroup, false);
        this.edTextComment = (EditText) inflate.findViewById(R.id.et_add_star);
        ((Button) inflate.findViewById(R.id.btnAddStar)).setOnClickListener(this);
        return inflate;
    }

    @Override
    public void onClick(View view) {
        if (view.getId() != R.id.btnAddStar) {
            return;
        }
        if (this.edTextComment.getText().toString().equals("")) {
            Toast.makeText(getActivity(), "Введите наименование", 1).show();
            return;
        }
        Intent intent = new Intent();
        intent.putExtra("new_tag", this.edTextComment.getText().toString());
        getTargetFragment().onActivityResult(getTargetRequestCode(), -1, intent);
        Toast.makeText(getActivity(), "Группа Добавлена", 0).show();
        dismiss();
    }

    @Override
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        AppLog.d(BookmarksDb.LOG_TAG, "Dialog 1: onCancel");
    }
}
