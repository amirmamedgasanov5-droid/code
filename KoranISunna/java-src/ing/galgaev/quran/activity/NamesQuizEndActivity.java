package ing.galgaev.quran.activity;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class NamesQuizEndActivity extends Activity {
    private static final String TAG = "NamesQuizEndActivity";
    private int correctAnswers;
    private int incorrectAnswers;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null && bundle.containsKey("correctAnswers") && bundle.containsKey("incorrectAnswers")) {
            this.correctAnswers = bundle.getInt("correctAnswers");
            this.incorrectAnswers = bundle.getInt("incorrectAnswers");
        } else if (getIntent().getExtras() != null && getIntent().getExtras().containsKey("correctAnswers") && getIntent().getExtras().containsKey("incorrectAnswers")) {
            this.correctAnswers = getIntent().getExtras().getInt("correctAnswers");
            this.incorrectAnswers = getIntent().getExtras().getInt("incorrectAnswers");
        } else {
            Log.w(TAG, "Data for the number of correct/incorrect answers was not provided. This indicates that this Activity was started incorrectly.");
            this.correctAnswers = 0;
            this.incorrectAnswers = 0;
        }
        setContentView(R.layout.quiz_end_summary);
        ((TextView) findViewById(R.id.quiz_end_correct_number)).setText(String.valueOf(this.correctAnswers));
        ((TextView) findViewById(R.id.quiz_end_incorrect_number)).setText(String.valueOf(this.incorrectAnswers));
        ((Button) findViewById(R.id.quiz_end_accept_button)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.NamesQuizEndActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                NamesQuizEndActivity.this.finish();
            }
        });
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        bundle.putInt("correctAnswers", this.correctAnswers);
        bundle.putInt("incorrectAnswers", this.incorrectAnswers);
        super.onSaveInstanceState(bundle);
    }
}
