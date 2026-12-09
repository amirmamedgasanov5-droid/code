package ing.galgaev.quran.bookmarks;

import android.content.Context;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogAddStarOldForPage;
import ing.galgaev.quran.objects.Stars_Child;
import ing.galgaev.quran.objects.Stars_Group;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* loaded from: classes.dex */
public class MakeBookmarkGroupsArray {
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    Context ctx;
    BookmarksDBAdapter dbBookmarksAdapter;
    boolean isPagerContent;
    KoranResInst resInst;
    int sorting_type;

    int reverseNumPager(int i) {
        return (i - 605) * (-1);
    }

    public MakeBookmarkGroupsArray(Context context, BookmarksDBAdapter bookmarksDBAdapter) {
        this.ctx = context;
        this.resInst = KoranResInst.getInstance(context);
        this.dbBookmarksAdapter = bookmarksDBAdapter;
    }

    public MakeBookmarkGroupsArray(Context context, BookmarksDBAdapter bookmarksDBAdapter, boolean z) {
        this.ctx = context;
        this.dbBookmarksAdapter = bookmarksDBAdapter;
        this.resInst = KoranResInst.getInstance(context);
        this.isPagerContent = z;
    }

    public ArrayList<Stars_Group> sozdaemGruppj(int i) {
        this.sorting_type = i;
        ArrayList<Stars_Group> arrayList = new ArrayList<>();
        for (Tag tag : this.dbBookmarksAdapter.getTags(i)) {
            if (!tag.name.equals(DB_GBookmarks.TagsTable.NO_TAG_EMPTY_TAG) || makeOneGroup_onTag(tag).getSpisokChildov().size() != 0) {
                arrayList.add(makeOneGroup_onTag(tag));
            }
        }
        return arrayList;
    }

    private Stars_Group makeOneGroup_onTag(Tag tag) {
        Stars_Group stars_Group = new Stars_Group();
        if (tag.name.equals(DB_GBookmarks.TagsTable.NO_TAG_EMPTY_TAG)) {
            stars_Group.setName(this.ctx.getString(R.string.stars_group_no));
        } else if (tag.name.equals(DB_GBookmarks.TagsTable.ADD_DUA_TAG)) {
            stars_Group.setName(this.ctx.getString(R.string.stars_group_dua));
        } else if (tag.name.equals(DB_GBookmarks.TagsTable.ADD_RUKIA_TAG)) {
            stars_Group.setName(this.ctx.getString(R.string.stars_group_rukia));
        } else {
            stars_Group.setName(tag.name);
        }
        stars_Group.setId(tag.id);
        ArrayList<Stars_Child> arrayList = new ArrayList<>();
        for (BookmarkObj bookmarkObj : this.dbBookmarksAdapter.getOneTag_allBookmarks(tag.id, this.sorting_type)) {
            Stars_Child stars_Child = new Stars_Child();
            stars_Child.setId(bookmarkObj.id);
            stars_Child.setSuraNum(bookmarkObj.sura.intValue());
            stars_Child.setAyaNum(bookmarkObj.ayah.intValue());
            stars_Child.setNote(bookmarkObj.note);
            stars_Child.setComment(bookmarkObj.comment);
            Log.d(DB_GBookmarks.LOG_TAG, "сура = " + bookmarkObj.sura + " ая = " + bookmarkObj.ayah);
            stars_Child.setPerevod(this.resInst.getSursTitles_Transliteration()[bookmarkObj.sura.intValue() + (-1)] + "  (" + bookmarkObj.sura + " : " + bookmarkObj.ayah + ") " + bookmarkObj.comment);
            arrayList.add(stars_Child);
        }
        stars_Group.setSpisokChildov(arrayList);
        return stars_Group;
    }

    private Stars_Group makeOneGroup_withoutTag() {
        Stars_Group stars_Group = new Stars_Group();
        stars_Group.setName(this.ctx.getString(R.string.stars_group_no));
        stars_Group.setId(-1);
        ArrayList<Stars_Child> arrayList = new ArrayList<>();
        for (BookmarkObj bookmarkObj : this.dbBookmarksAdapter.getBookmarks_withoutTags()) {
            Stars_Child stars_Child = new Stars_Child();
            stars_Child.setId(bookmarkObj.id);
            stars_Child.setSuraNum(bookmarkObj.sura.intValue());
            stars_Child.setAyaNum(bookmarkObj.ayah.intValue());
            stars_Child.setNote(bookmarkObj.note);
            stars_Child.setComment(bookmarkObj.comment);
            stars_Child.setPerevod(KoranResInst.getInstance(this.ctx).getSursTitles_Transliteration()[bookmarkObj.sura.intValue() - 1] + "  (" + bookmarkObj.sura + " : " + bookmarkObj.ayah + ") " + bookmarkObj.comment);
            arrayList.add(stars_Child);
        }
        stars_Group.setSpisokChildov(arrayList);
        return stars_Group;
    }

    private Stars_Group makeOneGroup_forPagesMode(Context context) {
        int parseInt;
        ArrayList arrayList = new ArrayList(context.getSharedPreferences("pref_QuranPapper", 0).getStringSet(DialogAddStarOldForPage.SPREF_STARS, new LinkedHashSet()));
        Stars_Group stars_Group = new Stars_Group();
        stars_Group.setName("Страница");
        stars_Group.setId(-1);
        ArrayList<Stars_Child> arrayList2 = new ArrayList<>();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            Stars_Child stars_Child = new Stars_Child();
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

    /* renamed from: get_TitleСomments, reason: contains not printable characters */
    public String m7get_Titleomments(String str, int i) {
        if (str == null) {
            return "Страница " + reverseNumPager(i + 1);
        }
        return "<![CDATA[<font color=\"#914951\">" + str + "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>Страница " + reverseNumPager(i + 1) + "</i></font></small></small>]]>";
    }
}
