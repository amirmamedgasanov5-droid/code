package ing.galgaev.quran.activity;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* loaded from: classes.dex */
final class NamesQuizQuestion {
    private final ArrayList<String> answers;
    private final String question;
    private final String questionType;

    private NamesQuizQuestion(String str, String str2, ArrayList<String> arrayList) {
        this.questionType = str;
        this.question = str2;
        this.answers = arrayList;
    }

    public static NamesQuizQuestion parse(String str) throws IllegalArgumentException {
        ArrayList arrayList = new ArrayList();
        if (str != null) {
            String[] split = str.split(",");
            if (4 < split.length) {
                String trim = split[0].trim();
                String trim2 = split[1].trim();
                for (int i = 2; i < split.length; i++) {
                    arrayList.add(split[i].trim());
                }
                return new NamesQuizQuestion(trim, trim2, arrayList);
            }
            throw new IllegalArgumentException("NamesQuizQuestion had insufficient parts. Note that at least two answers are required.");
        }
        throw new IllegalArgumentException("NamesQuizQuestion to be parsed was null.");
    }

    public final String getQuestionType() {
        return this.questionType;
    }

    public final String getQuestion() {
        return this.question;
    }

    public final List<String> getAnswers() {
        ArrayList arrayList = new ArrayList(this.answers);
        Collections.shuffle(arrayList);
        return arrayList;
    }

    public final String getAnswer() {
        return this.answers.get(0);
    }
}
