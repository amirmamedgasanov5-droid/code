package app.sakina.reader.core;

import android.content.Context;
import app.sakina.reader.R;

public class SurahNames extends QuranTextBase {
    String[] sur_names_arab;
    String[] sur_names_rus;
    String[] sur_names_transcript;

    public SurahNames(Context context) {
        super(context);
        getChaptNames();
    }

    public String[] getSursTitles_Arabic() {
        return this.sur_names_arab;
    }

    public String[] getSursTitles_Perevod() {
        return this.sur_names_rus;
    }

    public String[] getSursTitles_Transliteration() {
        return this.sur_names_transcript;
    }

    private void getChaptNames() {
        this.sur_names_transcript = this.ctx.getResources().getStringArray(R.array.Suri_names_transcription);
        this.sur_names_rus = this.ctx.getResources().getStringArray(R.array.Suri_names_perevod);
        this.sur_names_arab = this.ctx.getResources().getStringArray(R.array.Suri_names_arab);
    }
}
