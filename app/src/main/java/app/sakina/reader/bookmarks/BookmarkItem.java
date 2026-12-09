package app.sakina.reader.bookmarks;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class BookmarkItem {
    public final Integer ayah;
    public final String comment;
    public final int id;
    public final String note;
    public final Integer sura;
    public final List<Long> tags;
    public final long timestamp;

    public String getAyahText() {
        return null;
    }

    public BookmarkItem(int i, Integer num, Integer num2) {
        this(i, num, num2, "", "", System.currentTimeMillis());
    }

    public BookmarkItem(int i, Integer num, Integer num2, String str, String str2, long j) {
        this(i, num, num2, str, str2, j, Collections.emptyList());
    }

    public BookmarkItem(int i, Integer num, Integer num2, String str, String str2, long j, List<Long> list) {
        this.id = i;
        this.sura = num;
        this.ayah = num2;
        this.note = str;
        this.comment = str2;
        this.timestamp = j;
        this.tags = Collections.unmodifiableList(list);
    }

    public boolean isPageBookmark() {
        return this.sura == null && this.ayah == null;
    }

    public BookmarkItem withTags(List<Long> list) {
        return new BookmarkItem(this.id, this.sura, this.ayah, this.note, this.comment, this.timestamp, new ArrayList(list));
    }

    public BookmarkItem withAyahText(String str) {
        return new BookmarkWithAyahText(this, str);
    }
}
