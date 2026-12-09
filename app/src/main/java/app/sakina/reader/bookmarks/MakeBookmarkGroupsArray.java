package app.sakina.reader.bookmarks;

import android.content.Context;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.dialogs.DialogAddFavoriteLegacyForPage;
import app.sakina.reader.models.FavoriteChild;
import app.sakina.reader.models.FavoriteGroup;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;

public class MakeBookmarkGroupsArray {
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    Context ctx;
    BookmarksDBAdapter dbBookmarksAdapter;
    boolean isPagerContent;
    QuranTextProvider resInst;
    int sorting_type;

    int reverseNumPager(int i) {
        return (i - 605) * (-1);
    }

    public MakeBookmarkGroupsArray(Context context, BookmarksDBAdapter bookmarksDBAdapter) {
        this.ctx = context;
        this.resInst = QuranTextProvider.getInstance(context);
        this.dbBookmarksAdapter = bookmarksDBAdapter;
    }

    public MakeBookmarkGroupsArray(Context context, BookmarksDBAdapter bookmarksDBAdapter, boolean z) {
        this.ctx = context;
        this.dbBookmarksAdapter = bookmarksDBAdapter;
        this.resInst = QuranTextProvider.getInstance(context);
        this.isPagerContent = z;
    }

    public ArrayList<FavoriteGroup> sozdaemGruppj(int i) {
        this.sorting_type = i;
        ArrayList<FavoriteGroup> arrayList = new ArrayList<>();
        for (LabelTag tag : this.dbBookmarksAdapter.getTags(i)) {
            if (!tag.name.equals(BookmarksDb.TagsTable.NO_TAG_EMPTY_TAG) || makeOneGroup_onTag(tag).getSpisokChildov().size() != 0) {
                arrayList.add(makeOneGroup_onTag(tag));
            }
        }
        return arrayList;
    }

    private FavoriteGroup makeOneGroup_onTag(LabelTag tag) {
        FavoriteGroup stars_Group = new FavoriteGroup();
        if (tag.name.equals(BookmarksDb.TagsTable.NO_TAG_EMPTY_TAG)) {
            stars_Group.setName(this.ctx.getString(R.string.stars_group_no));
        } else if (tag.name.equals(BookmarksDb.TagsTable.ADD_DUA_TAG)) {
            stars_Group.setName(this.ctx.getString(R.string.stars_group_dua));
        } else if (tag.name.equals(BookmarksDb.TagsTable.ADD_RUKIA_TAG)) {
            stars_Group.setName(this.ctx.getString(R.string.stars_group_rukia));
        } else {
            stars_Group.setName(tag.name);
        }
        stars_Group.setId(tag.id);
        ArrayList<FavoriteChild> arrayList = new ArrayList<>();
        for (BookmarkItem bookmarkObj : this.dbBookmarksAdapter.getOneTag_allBookmarks(tag.id, this.sorting_type)) {
            FavoriteChild stars_Child = new FavoriteChild();
            stars_Child.setId(bookmarkObj.id);
            stars_Child.setSuraNum(bookmarkObj.sura.intValue());
            stars_Child.setAyaNum(bookmarkObj.ayah.intValue());
            stars_Child.setNote(bookmarkObj.note);
            stars_Child.setComment(bookmarkObj.comment);
            AppLog.d(BookmarksDb.LOG_TAG, "сура = " + bookmarkObj.sura + " ая = " + bookmarkObj.ayah);
            stars_Child.setPerevod(this.resInst.getSursTitles_Transliteration()[bookmarkObj.sura.intValue() + (-1)] + "  (" + bookmarkObj.sura + " : " + bookmarkObj.ayah + ") " + bookmarkObj.comment);
            arrayList.add(stars_Child);
        }
        stars_Group.setSpisokChildov(arrayList);
        return stars_Group;
    }

    private FavoriteGroup makeOneGroup_withoutTag() {
        FavoriteGroup stars_Group = new FavoriteGroup();
        stars_Group.setName(this.ctx.getString(R.string.stars_group_no));
        stars_Group.setId(-1);
        ArrayList<FavoriteChild> arrayList = new ArrayList<>();
        for (BookmarkItem bookmarkObj : this.dbBookmarksAdapter.getBookmarks_withoutTags()) {
            FavoriteChild stars_Child = new FavoriteChild();
            stars_Child.setId(bookmarkObj.id);
            stars_Child.setSuraNum(bookmarkObj.sura.intValue());
            stars_Child.setAyaNum(bookmarkObj.ayah.intValue());
            stars_Child.setNote(bookmarkObj.note);
            stars_Child.setComment(bookmarkObj.comment);
            stars_Child.setPerevod(QuranTextProvider.getInstance(this.ctx).getSursTitles_Transliteration()[bookmarkObj.sura.intValue() - 1] + "  (" + bookmarkObj.sura + " : " + bookmarkObj.ayah + ") " + bookmarkObj.comment);
            arrayList.add(stars_Child);
        }
        stars_Group.setSpisokChildov(arrayList);
        return stars_Group;
    }

    private FavoriteGroup makeOneGroup_forPagesMode(Context context) {
        int parseInt;
        ArrayList arrayList = new ArrayList(context.getSharedPreferences("pref_QuranPapper", 0).getStringSet(DialogAddFavoriteLegacyForPage.SPREF_STARS, new LinkedHashSet()));
        FavoriteGroup stars_Group = new FavoriteGroup();
        stars_Group.setName("Страница");
        stars_Group.setId(-1);
        ArrayList<FavoriteChild> arrayList2 = new ArrayList<>();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            FavoriteChild stars_Child = new FavoriteChild();
            String str2 = null;
            int indexOf = str.indexOf("&");
            if (indexOf != -1) {
                str2 = str.substring(indexOf + 1, str.length());
                parseInt = Integer.parseInt(str.substring(0, indexOf));
            } else {
                parseInt = Integer.parseInt(str);
            }
            stars_Child.setSuraNum(parseInt);
            stars_Child.setPerevod(m7get_Titleomments(str2, parseInt));
            arrayList2.add(stars_Child);
        }
        stars_Group.setSpisokChildov(arrayList2);
        return stars_Group;
    }

    public String m7get_Titleomments(String str, int i) {
        if (str == null) {
            return "Страница " + reverseNumPager(i + 1);
        }
        return "<![CDATA[<font color=\"#914951\">" + str + "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>Страница " + reverseNumPager(i + 1) + "</i></font></small></small>]]>";
    }
}
