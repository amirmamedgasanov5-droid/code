package app.sakina.reader.bookmarks;

public class BookmarkWithAyahText extends BookmarkItem {
    public final String ayahText;

    public BookmarkWithAyahText(BookmarkItem bookmarkObj, String str) {
        super(bookmarkObj.id, bookmarkObj.sura, bookmarkObj.ayah, bookmarkObj.note, bookmarkObj.comment, bookmarkObj.timestamp, bookmarkObj.tags);
        this.ayahText = str;
    }

    @Override
    public String getAyahText() {
        return this.ayahText;
    }
}
