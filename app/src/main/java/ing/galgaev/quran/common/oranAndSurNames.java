package ing.galgaev.quran.common;

import android.content.Context;
import ing.galgaev.quran.R;

/* renamed from: ing.galgaev.quran.common.КoranAndSurNames, reason: invalid class name */
/* loaded from: classes.dex */
public class oranAndSurNames extends KoranResBase {
    String[] sur_names_arab;
    String[] sur_names_rus;
    String[] sur_names_transcript;

    public oranAndSurNames(Context context) {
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
