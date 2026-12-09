package ing.galgaev.quran.bookmarks;

/* loaded from: classes.dex */
public class BookmarkWithAyahText extends BookmarkObj {
    public final String ayahText;

    public BookmarkWithAyahText(BookmarkObj bookmarkObj, String str) {
        super(bookmarkObj.id, bookmarkObj.sura, bookmarkObj.ayah, bookmarkObj.note, bookmarkObj.comment, bookmarkObj.timestamp, bookmarkObj.tags);
        this.ayahText = str;
    }

    @Override // ing.galgaev.quran.bookmarks.BookmarkObj
    public String getAyahText() {
        return this.ayahText;
    }
}
