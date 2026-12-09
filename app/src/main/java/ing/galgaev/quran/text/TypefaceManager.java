package ing.galgaev.quran.text;

import android.graphics.Typeface;
import android.util.SparseArray;

/** Реестр арабских шрифтов, доступных по числовому идентификатору. */
public final class TypefaceManager {
    private static final SparseArray<Typeface> REGISTRY = new SparseArray<>();

    private TypefaceManager() {
    }

    public static synchronized void registerTypeface(FontFile font, Object id) {
        REGISTRY.put(((Integer) id).intValue(), font.getTypeface());
    }

    public static synchronized Typeface getTypeface(Object id) {
        Typeface found = REGISTRY.get(((Integer) id).intValue());
        return found != null ? found : Typeface.DEFAULT;
    }
}
