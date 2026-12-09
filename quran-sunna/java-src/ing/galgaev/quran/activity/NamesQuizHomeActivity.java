package ing.galgaev.quran.activity;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class NamesQuizHomeActivity extends Activity {
    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.home);
        ((Button) findViewById(R.id.btn_start_quiz)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.NamesQuizHomeActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent(NamesQuizHomeActivity.this, (Class<?>) NamesQuizActivity.class);
                try {
                    int parseInt = Integer.parseInt(((EditText) NamesQuizHomeActivity.this.findViewById(R.id.input_number_of_questions)).getText().toString());
                    if (parseInt < 1) {
                        Toast.makeText(NamesQuizHomeActivity.this.getApplicationContext(), NamesQuizHomeActivity.this.getResources().getString(R.string.invalid_number_of_questions), 1).show();
                    } else {
                        intent.putExtra("numberOfQuestions", parseInt);
                        NamesQuizHomeActivity.this.startActivity(intent);
                    }
                } catch (NumberFormatException unused) {
                    Toast.makeText(NamesQuizHomeActivity.this.getApplicationContext(), NamesQuizHomeActivity.this.getResources().getString(R.string.invalid_number_of_questions), 1).show();
                }
            }
        });
    }
}
