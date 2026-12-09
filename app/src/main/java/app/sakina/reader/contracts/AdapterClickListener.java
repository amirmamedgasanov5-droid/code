package app.sakina.reader.contracts;

import android.view.View;

public interface AdapterClickListener {
    void longClick(int i, View view);

    void simpleClick(int i, View view);
}
