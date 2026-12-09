package ing.galgaev.quran.bookmarks;

import java.util.List;

/* loaded from: classes.dex */
public class BookmarkData {
    private final List<BookmarkObj> bookmarks;
    private final List<Tag> tags;

    public BookmarkData(List<Tag> list, List<BookmarkObj> list2) {
        this.tags = list;
        this.bookmarks = list2;
    }

    public List<Tag> getTags() {
        return this.tags;
    }

    public List<BookmarkObj> getBookmarks() {
        return this.bookmarks;
    }
}
