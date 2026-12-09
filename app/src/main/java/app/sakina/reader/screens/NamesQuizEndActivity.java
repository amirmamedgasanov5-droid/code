package app.sakina.reader.screens;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import app.sakina.reader.R;
import app.sakina.reader.core.AppLog;

public class NamesQuizEndActivity extends Activity {
    private static final String TAG = "NamesQuizEndActivity";
    private int correctAnswers;
    private int incorrectAnswers;

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null && bundle.containsKey("correctAnswers") && bundle.containsKey("incorrectAnswers")) {
            this.correctAnswers = bundle.getInt("correctAnswers");
            this.incorrectAnswers = bundle.getInt("incorrectAnswers");
        } else if (getIntent().getExtras() != null && getIntent().getExtras().containsKey("correctAnswers") && getIntent().getExtras().containsKey("incorrectAnswers")) {
            this.correctAnswers = getIntent().getExtras().getInt("correctAnswers");
            this.incorrectAnswers = getIntent().getExtras().getInt("incorrectAnswers");
        } else {
            AppLog.w(TAG, "Data for the number of correct/incorrect answers was not provided. This indicates that this Activity was started incorrectly.");
            this.correctAnswers = 0;
            this.incorrectAnswers = 0;
        }
        setContentView(R.layout.ui_5b5);
        ((TextView) findViewById(R.id.w_859)).setText(String.valueOf(this.correctAnswers));
        ((TextView) findViewById(R.id.w_7c1)).setText(String.valueOf(this.incorrectAnswers));
        ((Button) findViewById(R.id.w_642)).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                NamesQuizEndActivity.this.finish();
            }
        });
    }

    @Override
    protected void onSaveInstanceState(Bundle bundle) {
        bundle.putInt("correctAnswers", this.correctAnswers);
        bundle.putInt("incorrectAnswers", this.incorrectAnswers);
        super.onSaveInstanceState(bundle);
    }
}
