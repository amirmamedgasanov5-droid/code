package ing.galgaev.quran.text;

import android.graphics.Typeface;
import java.io.File;

/** Шрифт, загруженный из файла. */
public final class FontFile {
    private final Typeface typeface;

    public FontFile(File file) {
        this.typeface = Typeface.createFromFile(file);
    }

    public Typeface getTypeface() {
        return typeface;
    }
}
