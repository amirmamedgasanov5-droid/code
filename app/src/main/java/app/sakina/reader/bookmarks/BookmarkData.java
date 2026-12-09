package app.sakina.reader.bookmarks;

import java.util.List;

public class BookmarkData {
    private final List<BookmarkItem> bookmarks;
    private final List<LabelTag> tags;

    public BookmarkData(List<LabelTag> list, List<BookmarkItem> list2) {
        this.tags = list;
        this.bookmarks = list2;
    }

    public List<LabelTag> getTags() {
        return this.tags;
    }

    public List<BookmarkItem> getBookmarks() {
        return this.bookmarks;
    }
}
