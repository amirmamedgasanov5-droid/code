package ing.galgaev.quran.activity;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.text.SpannableString;
import android.text.style.UnderlineSpan;
import android.view.View;
import android.widget.AdapterView;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranGroupsSpinnerAdapter;
import ing.galgaev.quran.bookmarks.BookmarksDBAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.bookmarks.Tag;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.objects.GroupStarObj;
import ing.galgaev.quran.saview.VaiToast;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class BookmarkDlg_Activity extends FragmentActivity implements View.OnClickListener, MyAdapterClickListner {
    QuranGroupsSpinnerAdapter adapter;
    BookmarksDBAdapter bookAdapter;
    int child_ID;
    EditText edTextComment;
    EditText etBegin;
    EditText etEnd;
    int group_ID;
    int idBookmark;
    private boolean isBookmarkStation;
    private boolean isNoNeedFixChangesInPref;
    int[] kolAyatov;
    private LinearLayout linLayRange;
    int nomerAyaInt;
    int nomerSuriInt;
    SharedPreferences sPref;
    ArrayList<GroupStarObj> spinCheckList;
    Spinner spinner;
    List<Tag> tagsListSpinner;
    TextView tvComment;
    TextView tvRange;

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.bookmarks);
        Intent intent = getIntent();
        this.nomerSuriInt = intent.getIntExtra("nomerSuri", 1);
        this.nomerAyaInt = intent.getIntExtra("nomerAya", 0);
        this.child_ID = intent.getIntExtra("child_ID", -1);
        this.group_ID = intent.getIntExtra("group_ID", -1);
        this.isBookmarkStation = intent.getBooleanExtra("isBookmarkStation", false);
        this.isNoNeedFixChangesInPref = intent.getBooleanExtra("noNeedDetectChangesInPref", false);
        this.sPref = PreferenceManager.getDefaultSharedPreferences(this);
        this.bookAdapter = new BookmarksDBAdapter(this);
        this.idBookmark = this.bookAdapter.getBookmarkID(this.nomerSuriInt, this.nomerAyaInt);
        Log.d(DB_GBookmarks.LOG_TAG, "idBookmark  =  " + this.idBookmark);
        setSpinner();
        this.tvComment = (TextView) findViewById(R.id.tv_comment);
        this.edTextComment = (EditText) findViewById(R.id.et_add_star);
        this.edTextComment.setText(this.bookAdapter.getBookmarkComment(this.nomerSuriInt, this.nomerAyaInt));
        Button button = (Button) findViewById(R.id.btnSomeChange);
        Button button2 = (Button) findViewById(R.id.btnModular);
        button.setOnClickListener(this);
        button2.setOnClickListener(this);
        this.tvComment.setText("Комментарий к Аяту " + this.nomerAyaInt);
        this.tvRange = (TextView) findViewById(R.id.tv_range_select);
        SpannableString spannableString = new SpannableString("Несколько аятов?");
        spannableString.setSpan(new UnderlineSpan(), 0, spannableString.length(), 0);
        this.tvRange.setText(spannableString);
        this.linLayRange = (LinearLayout) findViewById(R.id.linLayRange);
        this.linLayRange.setVisibility(8);
        this.etBegin = (EditText) findViewById(R.id.et_start);
        this.etEnd = (EditText) findViewById(R.id.et_end);
        this.etBegin.setText(String.valueOf(this.nomerAyaInt));
        this.etEnd.setText(String.valueOf(this.nomerAyaInt));
        if (this.isBookmarkStation) {
            this.tvRange.setVisibility(8);
            button.setText("Изменить");
            button2.setText("Удалить");
        } else {
            Quran_Groups_Content_Activity.isDbBookmarksEdited = true;
            this.kolAyatov = KoranResInst.getInstance(this).getKol_aya_v_surah();
            this.tvRange.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.BookmarkDlg_Activity.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    BookmarkDlg_Activity.this.linLayRange.setVisibility(0);
                    BookmarkDlg_Activity.this.tvRange.setText("Выберите диапазон");
                    BookmarkDlg_Activity.this.tvComment.setVisibility(8);
                    BookmarkDlg_Activity.this.edTextComment.setVisibility(8);
                }
            });
        }
    }

    private void setSpinner() {
        this.spinner = (Spinner) findViewById(R.id.spinnerTags);
        this.adapter = new QuranGroupsSpinnerAdapter(this, 0, makeSpinnerList());
        this.spinner.setAdapter((SpinnerAdapter) this.adapter);
        this.spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.activity.BookmarkDlg_Activity.2
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                RelativeLayout relativeLayout = (RelativeLayout) adapterView.getChildAt(0);
                if (relativeLayout != null) {
                    TextView textView = (TextView) relativeLayout.findViewById(R.id.text);
                    CheckBox checkBox = (CheckBox) relativeLayout.findViewById(R.id.checkbox);
                    textView.setText(BookmarkDlg_Activity.this.getString(R.string.select_list_groups_stars));
                    textView.setGravity(17);
                    checkBox.setVisibility(4);
                }
            }
        });
    }

    private ArrayList<GroupStarObj> makeSpinnerList() {
        this.spinCheckList = new ArrayList<>();
        this.tagsListSpinner = this.bookAdapter.getTagsSpinner();
        List<Integer> oneBookmarkTags = this.bookAdapter.getOneBookmarkTags(this.idBookmark);
        Log.d(DB_GBookmarks.LOG_TAG, "Количество связанных Групп =  " + oneBookmarkTags.size());
        for (Tag tag : this.tagsListSpinner) {
            GroupStarObj groupStarObj = new GroupStarObj();
            groupStarObj.setTitle(tag.name);
            groupStarObj.setSelected(false);
            Iterator<Integer> it = oneBookmarkTags.iterator();
            while (it.hasNext()) {
                if (tag.id == it.next().intValue()) {
                    groupStarObj.setSelected(true);
                }
            }
            this.spinCheckList.add(groupStarObj);
        }
        return this.spinCheckList;
    }

    void refreshSpinnerAdapter() {
        this.adapter.myRefreshAdapter(makeSpinnerList());
    }

    private void perviiPunkt() {
        GroupStarObj groupStarObj = new GroupStarObj();
        groupStarObj.setTitle("Создать Новую Группу");
        groupStarObj.setSelected(false);
        this.spinCheckList.add(groupStarObj);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (id != R.id.btnModular) {
            if (id == R.id.btnSomeChange) {
                addBookmarkBottom();
            }
        } else if (this.isBookmarkStation) {
            removeOneBookmark();
        } else {
            oneFragOpen();
        }
        fixChangesInPref();
        setResult(-1);
        finish();
    }

    private void fixChangesInPref() {
        if (this.isNoNeedFixChangesInPref) {
            return;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "БАЗА МЕНЯЛАСЬ ИЗ КОНТЕНТА");
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putBoolean("isGroupsChangedFromContent", true);
        edit.commit();
    }

    private void oneFragOpen() {
        Intent intent = new Intent();
        intent.setClass(this, Frag_One_Box.class);
        startActivity(intent);
    }

    private void fragsPagerOpen(int i) {
        Intent intent = new Intent();
        intent.putExtra("openFragment", i);
        intent.setClass(this, FragBox_vPager_Books.class);
        startActivity(intent);
    }

    private void removeOneBookmark() {
        Log.d(DB_GBookmarks.LOG_TAG, "id   g=  " + this.group_ID + "  c=  " + this.child_ID);
        this.bookAdapter.removeOneBookmark_fromOneGroup(this.child_ID, this.group_ID);
    }

    private void addBookmarkBottom() {
        if (this.idBookmark == -1) {
            showToast("Добавлена в <br>\"Закладки (вне групп)\"", 0);
        }
        int parseInt = Integer.parseInt(this.etBegin.getText().toString());
        int parseInt2 = Integer.parseInt(this.etEnd.getText().toString());
        if (parseInt2 - parseInt == 0) {
            this.idBookmark = this.bookAdapter.addBookmarkComment(this.nomerSuriInt, this.nomerAyaInt, this.edTextComment.getText().toString());
            this.bookAdapter.includeInNO_Group(this.idBookmark);
            return;
        }
        int i = this.kolAyatov[this.nomerSuriInt - 1];
        if (parseInt2 > i) {
            showToast("В этой суре только  " + i + " Ая", 0);
            parseInt2 = i;
        }
        this.bookAdapter.addRangeBookmarks(this.spinCheckList, this.nomerSuriInt, parseInt, parseInt2);
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
        Log.d(DB_GBookmarks.LOG_TAG, "simpleClick " + i);
        if (this.idBookmark == -1) {
            this.idBookmark = this.bookAdapter.addBookmarkComment(this.nomerSuriInt, this.nomerAyaInt, this.edTextComment.getText().toString());
            showToast("Закладка Создана<br>добавлена в группу<br><br>" + this.tagsListSpinner.get(i).name, 400);
        }
        if (this.spinCheckList.get(i).isSelected()) {
            Log.d(DB_GBookmarks.LOG_TAG, "spinner.OnItemSelectedListener ДОБАВИТЬ в группу " + this.tagsListSpinner.get(i).name);
            this.bookAdapter.includeInGroup((long) this.idBookmark, (long) this.tagsListSpinner.get(i).id);
        } else {
            Log.d(DB_GBookmarks.LOG_TAG, "spinner.OnItemSelectedListener УДАЛИТЬ из группы " + this.tagsListSpinner.get(i).name);
            if (this.bookAdapter.removeOneBookmark_fromOneGroup(this.idBookmark, this.tagsListSpinner.get(i).id) == -1) {
                this.idBookmark = -1;
            }
        }
        setResult(-1);
        fixChangesInPref();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.bookAdapter.closeDB();
    }

    public void showToast(String str, int i) {
        new VaiToast(this, str, 17, i);
    }
}
