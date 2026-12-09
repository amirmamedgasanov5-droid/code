package ing.galgaev.quran.activity;

import android.app.Activity;
import android.content.Intent;
import android.content.res.Resources;
import android.os.AsyncTask;
import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.Random;

/* loaded from: classes.dex */
public class NamesQuizActivity extends Activity {
    public static final int DEFAULT_NUMBER_OF_QUESTIONS = 20;
    private static final String TAG = "NamesQuizActivity";
    private int correctAnswers;
    private int currentQuestion;
    private int incorrectAnswers;
    String[] namesArabic;
    String[] namesRussia;
    private int numberOfQuestions;
    private ArrayList<NamesQuizQuestion> questions;
    private long seed;

    static /* synthetic */ int access$408(NamesQuizActivity namesQuizActivity) {
        int i = namesQuizActivity.currentQuestion;
        namesQuizActivity.currentQuestion = i + 1;
        return i;
    }

    static /* synthetic */ int access$508(NamesQuizActivity namesQuizActivity) {
        int i = namesQuizActivity.correctAnswers;
        namesQuizActivity.correctAnswers = i + 1;
        return i;
    }

    static /* synthetic */ int access$608(NamesQuizActivity namesQuizActivity) {
        int i = namesQuizActivity.incorrectAnswers;
        namesQuizActivity.incorrectAnswers = i + 1;
        return i;
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.questions = new ArrayList<>();
        Resources resources = getResources();
        this.namesArabic = resources.getStringArray(R.array.namesofGod_arabic);
        this.namesRussia = resources.getStringArray(R.array.namesofGod_rus);
        if (bundle != null) {
            if (bundle.containsKey("seed")) {
                this.seed = bundle.getLong("seed");
            } else {
                this.seed = new Random().nextLong();
            }
            if (bundle.containsKey("currentQuestion")) {
                this.currentQuestion = bundle.getInt("currentQuestion");
            } else {
                this.currentQuestion = 0;
            }
            if (bundle.containsKey("correctAnswers")) {
                this.correctAnswers = bundle.getInt("correctAnswers");
            } else {
                this.correctAnswers = 0;
            }
            if (bundle.containsKey("incorrectAnswers")) {
                this.incorrectAnswers = bundle.getInt("incorrectAnswers");
            } else {
                this.incorrectAnswers = 0;
            }
        } else {
            this.seed = new Random().nextLong();
            this.currentQuestion = 0;
            this.correctAnswers = 0;
            this.incorrectAnswers = 0;
        }
        if (bundle != null && bundle.containsKey("numberOfQuestions")) {
            this.numberOfQuestions = bundle.getInt("numberOfQuestions");
        } else if (getIntent().getExtras() != null && getIntent().getExtras().containsKey("numberOfQuestions")) {
            this.numberOfQuestions = getIntent().getExtras().getInt("numberOfQuestions");
        }
        new LoadQuestionsTask().execute("questions");
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        bundle.putLong("seed", this.seed);
        bundle.putInt("currentQuestion", this.currentQuestion);
        bundle.putInt("correctAnswers", this.correctAnswers);
        bundle.putInt("incorrectAnswers", this.incorrectAnswers);
        bundle.putInt("numberOfQuestions", this.numberOfQuestions);
        super.onSaveInstanceState(bundle);
    }

    private ArrayList<String> loadQuestions(String str) {
        ArrayList<String> arrayList = new ArrayList<>();
        try {
            for (String str2 : getAssets().list(str)) {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(getAssets().open(str + PNG_Paper_Service.IN_DIR + str2)));
                while (true) {
                    String readLine = bufferedReader.readLine();
                    if (readLine != null) {
                        if (!readLine.startsWith("//") && readLine.length() != 0) {
                            arrayList.add(readLine);
                        }
                    }
                }
            }
        } catch (IOException unused) {
        }
        return arrayList;
    }

    private class LoadQuestionsTask extends AsyncTask<String, Integer, Void> {
        private LoadQuestionsTask() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public Void doInBackground(String... strArr) {
            String str;
            String str2;
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            for (String str3 : NamesQuizActivity.this.namesRussia) {
                if (!str3.contains(",")) {
                    if (!arrayList2.contains(str3)) {
                        arrayList2.add(str3);
                    }
                } else {
                    for (String str4 : str3.split(",")) {
                        if (!arrayList2.contains(str4.trim())) {
                            arrayList2.add(str4.trim());
                        }
                    }
                }
            }
            Random random = new Random(NamesQuizActivity.this.seed);
            Collections.shuffle(arrayList2, random);
            for (int i = 0; i < NamesQuizActivity.this.namesRussia.length - 1; i++) {
                if (NamesQuizActivity.this.namesRussia[i].contains(",")) {
                    for (String str5 : NamesQuizActivity.this.namesRussia[i].split(",")) {
                        String str6 = NamesQuizActivity.this.namesArabic[i] + "," + NamesQuizActivity.this.namesArabic[i] + "," + str5.trim();
                        for (int i2 = 0; i2 < 3; i2++) {
                            Object obj = arrayList2.get(random.nextInt(arrayList2.size()));
                            while (true) {
                                str2 = (String) obj;
                                if (str6.contains(str2)) {
                                    obj = arrayList2.get(random.nextInt(arrayList2.size()));
                                }
                            }
                            str6 = str6 + "," + str2;
                        }
                        arrayList.add(str6);
                    }
                } else {
                    String str7 = NamesQuizActivity.this.namesArabic[i] + "," + NamesQuizActivity.this.namesArabic[i] + "," + NamesQuizActivity.this.namesRussia[i];
                    for (int i3 = 0; i3 < 3; i3++) {
                        Object obj2 = arrayList2.get(random.nextInt(arrayList2.size()));
                        while (true) {
                            str = (String) obj2;
                            if (str7.contains(str)) {
                                obj2 = arrayList2.get(random.nextInt(arrayList2.size()));
                            }
                        }
                        str7 = str7 + "," + str;
                    }
                    arrayList.add(str7);
                }
            }
            Collections.shuffle(arrayList, new Random(NamesQuizActivity.this.seed));
            if (NamesQuizActivity.this.numberOfQuestions < arrayList.size()) {
                NamesQuizActivity.this.questions = new ArrayList();
                for (String str8 : arrayList.subList(0, NamesQuizActivity.this.numberOfQuestions)) {
                    try {
                        NamesQuizActivity.this.questions.add(NamesQuizQuestion.parse(str8));
                    } catch (IllegalArgumentException unused) {
                        Log.e(NamesQuizActivity.TAG, "Unable to parse question: " + str8);
                    }
                }
                return null;
            }
            NamesQuizActivity.this.questions = new ArrayList();
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                String str9 = (String) it.next();
                try {
                    NamesQuizActivity.this.questions.add(NamesQuizQuestion.parse(str9));
                } catch (IllegalArgumentException unused2) {
                    Log.e(NamesQuizActivity.TAG, "Unable to parse question: " + str9);
                }
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(Void r1) {
            if (!NamesQuizActivity.this.questions.isEmpty()) {
                displayQuestion(NamesQuizActivity.this.currentQuestion);
            } else {
                NamesQuizActivity.this.finish();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void displayQuestion(final int i) {
            NamesQuizActivity.this.setContentView(R.layout.quiz);
            ((TextView) NamesQuizActivity.this.findViewById(R.id.quiz_topic)).setText(((NamesQuizQuestion) NamesQuizActivity.this.questions.get(i)).getQuestionType());
            ListView listView = (ListView) NamesQuizActivity.this.findViewById(R.id.quiz_answers);
            NamesQuizActivity namesQuizActivity = NamesQuizActivity.this;
            listView.setAdapter((ListAdapter) new ArrayAdapter(namesQuizActivity, R.layout.quiz_answer_row, ((NamesQuizQuestion) namesQuizActivity.questions.get(i)).getAnswers().toArray(new String[0])));
            listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.activity.NamesQuizActivity.LoadQuestionsTask.1
                @Override // android.widget.AdapterView.OnItemClickListener
                public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
                    if (((TextView) view).getText().toString().equals(((NamesQuizQuestion) NamesQuizActivity.this.questions.get(i)).getAnswer())) {
                        NamesQuizActivity.access$508(NamesQuizActivity.this);
                        Toast.makeText(NamesQuizActivity.this.getApplicationContext(), NamesQuizActivity.this.getResources().getString(R.string.answer_correct), 0).show();
                    } else {
                        NamesQuizActivity.access$608(NamesQuizActivity.this);
                        Toast.makeText(NamesQuizActivity.this.getApplicationContext(), NamesQuizActivity.this.getResources().getString(R.string.answer_incorrect), 0).show();
                    }
                    NamesQuizActivity.access$408(NamesQuizActivity.this);
                    if (NamesQuizActivity.this.currentQuestion <= NamesQuizActivity.this.questions.size() - 1) {
                        LoadQuestionsTask loadQuestionsTask = LoadQuestionsTask.this;
                        loadQuestionsTask.displayQuestion(NamesQuizActivity.this.currentQuestion);
                        return;
                    }
                    Intent intent = new Intent(NamesQuizActivity.this, (Class<?>) NamesQuizEndActivity.class);
                    intent.putExtra("correctAnswers", NamesQuizActivity.this.correctAnswers);
                    intent.putExtra("incorrectAnswers", NamesQuizActivity.this.incorrectAnswers);
                    NamesQuizActivity.this.startActivity(intent);
                    NamesQuizActivity.this.finish();
                }
            });
        }
    }
}
