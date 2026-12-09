package com.tilawa.reader;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.widget.Toast;

/** Shared copy/share/bookmark helpers. */
public final class VerseActions {
    private VerseActions() {}

    public static String text(Context c, Verse v, String lang, boolean withTranslation) {
        Surah s = QuranRepo.get(c).surah(v.surah);
        StringBuilder b = new StringBuilder(v.arabic);
        if (withTranslation) b.append("\n\n").append(v.translation(lang));
        b.append("\n\n— ").append(s.translit).append(' ').append(v.surah).append(':').append(v.number);
        return b.toString();
    }

    public static void copy(Context c, Verse v, Prefs p) {
        ClipboardManager cm = (ClipboardManager) c.getSystemService(Context.CLIPBOARD_SERVICE);
        cm.setPrimaryClip(ClipData.newPlainText("verse", text(c, v, p.lang(), p.showTranslation())));
        Toast.makeText(c, R.string.copied, Toast.LENGTH_SHORT).show();
    }

    public static void share(Context c, Verse v, Prefs p) {
        Intent i = new Intent(Intent.ACTION_SEND);
        i.setType("text/plain");
        i.putExtra(Intent.EXTRA_TEXT, text(c, v, p.lang(), p.showTranslation()));
        c.startActivity(Intent.createChooser(i, c.getString(R.string.share)));
    }

    public static void toggleBookmark(Context c, Verse v, Prefs p) {
        boolean added = p.toggleBookmark(v.key());
        Toast.makeText(c, added ? R.string.bookmark_added : R.string.bookmark_removed, Toast.LENGTH_SHORT).show();
    }
}
