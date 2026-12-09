package ing.galgaev.quran.fragments;

import android.app.ProgressDialog;
import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.text.Html;
import android.view.ContextMenu;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ExpandableListView;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.BookmarkDlg_Activity;
import ing.galgaev.quran.activity.Quran_Groups_Content_Activity;
import ing.galgaev.quran.adapters.QuranStarsTagsExpListAdapter;
import ing.galgaev.quran.bookmarks.BookmarksDBAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.bookmarks.MakeBookmarkGroupsArray;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogGoTo;
import ing.galgaev.quran.dialog.DialogTagAdd;
import ing.galgaev.quran.dialog.DialogTagUpdate;
import ing.galgaev.quran.iodata.DB_ImExport;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.objects.Stars_Child;
import ing.galgaev.quran.objects.Stars_Group;
import ing.galgaev.quran.saview.VaiToast;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class StarsQuranGroupsChapFragment extends Fragment {
    private static final int REQUEST_ADD_TAG_DAIALOG = 1;
    private static final int REQUEST_TAG_ACTIVITY = 3;
    private static final int REQUEST_UPDATE_TAG_DAIALOG = 2;
    private QuranStarsTagsExpListAdapter adapter;
    BookmarksDBAdapter bookmarksAdapter;
    DialogFragment dlgGoTo;
    DialogFragment dlgTagAdd;
    DialogFragment dlgTagUpdate;
    private ExpandableListView expandList;
    private ArrayList<Stars_Group> fromDB_Data;
    MakeBookmarkGroupsArray groupsMaker;
    TextView head_tv;
    SharedPreferences sp_Menu;
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    private int sorting_type = 2;
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment.2
        @Override // android.widget.ExpandableListView.OnChildClickListener
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            StarsQuranGroupsChapFragment.this.startGropsList(i, i2);
            return false;
        }
    };

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.bookmarksAdapter = new BookmarksDBAdapter(getActivity());
        this.groupsMaker = new MakeBookmarkGroupsArray(getActivity(), this.bookmarksAdapter);
        this.fromDB_Data = this.groupsMaker.sozdaemGruppj(this.sorting_type);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        offDetectChangesFromContent();
        this.dlgGoTo = new DialogGoTo();
        this.dlgTagAdd = new DialogTagAdd();
        this.dlgTagUpdate = new DialogTagUpdate();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_list_expandable, viewGroup, false);
        this.expandList = (ExpandableListView) inflate.findViewById(R.id.Stars_exp_list);
        HeaderForELV(layoutInflater);
        if (Build.VERSION.SDK_INT >= 21) {
            this.expandList.setNestedScrollingEnabled(true);
        }
        this.adapter = new QuranStarsTagsExpListAdapter(getActivity(), this.fromDB_Data);
        this.expandList.setAdapter(this.adapter);
        this.expandList.setOnChildClickListener(this.childClick);
        registerForContextMenu(this.expandList);
        setHasOptionsMenu(true);
        return inflate;
    }

    private void HeaderForELV(LayoutInflater layoutInflater) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_header_item, (ViewGroup) null);
        this.head_tv = (TextView) inflate.findViewById(R.id.tv_lastpos_Names);
        inflate.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent();
                intent.setClass(StarsQuranGroupsChapFragment.this.getActivity(), Q_ListMiX.class);
                intent.putExtra("nomerSuri", StarsQuranGroupsChapFragment.this.sp_Menu.getInt("lastSura", 1));
                intent.putExtra("nomerAya", StarsQuranGroupsChapFragment.this.sp_Menu.getInt("lastAya", 1));
                StarsQuranGroupsChapFragment.this.startActivity(intent);
            }
        });
        this.expandList.addHeaderView(inflate);
    }

    public void startGropsList(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), Quran_Groups_Content_Activity.class);
        intent.putParcelableArrayListExtra("contentData", this.fromDB_Data);
        intent.putExtra("nPage", i);
        intent.putExtra("nListElement", i2);
        intent.putExtra("nSortingType", this.sorting_type);
        startActivity(intent);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.stars_groups, menu);
        menu.findItem(R.id.item_sorting_alphabet).setChecked(true);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_add_dua_db /* 2131296539 */:
                if (this.bookmarksAdapter.get_Group_ID_by_name(DB_GBookmarks.TagsTable.ADD_DUA_TAG) != -1) {
                    new VaiToast(getActivity(), "Группа добавлена ранее");
                    return super.onOptionsItemSelected(menuItem);
                }
                final ProgressDialog progressDialog = new ProgressDialog(getActivity());
                progressDialog.setTitle(Panel_Construction.BOOKMARKS);
                progressDialog.setMessage("Дуа - Добавляю группу...");
                progressDialog.setCancelable(false);
                progressDialog.show();
                new Thread(new Runnable() { // from class: ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment.4
                    @Override // java.lang.Runnable
                    public void run() {
                        StarsQuranGroupsChapFragment.this.bookmarksAdapter.addDuas();
                        StarsQuranGroupsChapFragment.this.getActivity().runOnUiThread(new Thread(new Runnable() { // from class: ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment.4.1
                            @Override // java.lang.Runnable
                            public void run() {
                                progressDialog.dismiss();
                                StarsQuranGroupsChapFragment.this.colapseAllGroups();
                                StarsQuranGroupsChapFragment.this.restartAdapter();
                            }
                        }));
                    }
                }).start();
                break;
            case R.id.item_add_rukia_db /* 2131296541 */:
                if (this.bookmarksAdapter.get_Group_ID_by_name(DB_GBookmarks.TagsTable.ADD_RUKIA_TAG) != -1) {
                    new VaiToast(getActivity(), "Группа добавлена ранее");
                    return super.onOptionsItemSelected(menuItem);
                }
                final ProgressDialog progressDialog2 = new ProgressDialog(getActivity());
                progressDialog2.setTitle(Panel_Construction.BOOKMARKS);
                progressDialog2.setMessage("Рукъя - Добавляю группу...");
                progressDialog2.setCancelable(false);
                progressDialog2.show();
                new Thread(new Runnable() { // from class: ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment.3
                    @Override // java.lang.Runnable
                    public void run() {
                        StarsQuranGroupsChapFragment.this.bookmarksAdapter.addRukia();
                        StarsQuranGroupsChapFragment.this.getActivity().runOnUiThread(new Thread(new Runnable() { // from class: ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment.3.1
                            @Override // java.lang.Runnable
                            public void run() {
                                progressDialog2.dismiss();
                                StarsQuranGroupsChapFragment.this.colapseAllGroups();
                                StarsQuranGroupsChapFragment.this.restartAdapter();
                            }
                        }));
                    }
                }).start();
                break;
            case R.id.item_add_tag /* 2131296543 */:
                zhdemOtvetOfDialoga();
                break;
            case R.id.item_export_db /* 2131296556 */:
                DB_ImExport.exportDB(getActivity(), getActivity().getDatabasePath(DB_GBookmarks.DB_NAME).toString());
                break;
            case R.id.item_help /* 2131296559 */:
                try {
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse("vnd.youtube://Nht0uK_c_rQ")));
                    break;
                } catch (ActivityNotFoundException e) {
                    e.printStackTrace();
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://youtu.be/Nht0uK_c_rQ")));
                    break;
                }
            case R.id.item_import_db /* 2131296560 */:
                showAlert_Dialog(null);
                break;
            case R.id.item_sorting_alphabet /* 2131296588 */:
                menuItem.setChecked(true);
                this.sorting_type = 2;
                colapseAllGroups();
                restartAdapter();
                break;
            case R.id.item_sorting_comment /* 2131296589 */:
                menuItem.setChecked(true);
                this.sorting_type = 4;
                colapseAllGroups();
                restartAdapter();
                break;
            case R.id.item_sorting_date /* 2131296590 */:
                menuItem.setChecked(true);
                this.sorting_type = 0;
                colapseAllGroups();
                restartAdapter();
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void zhdemOtvetOfDialoga() {
        this.dlgTagAdd.setTargetFragment(this, 1);
        this.dlgTagAdd.show(getFragmentManager(), "dlgTagAdd");
    }

    private void zhdemOtvetOfDialogaUpdate(int i, String str) {
        Bundle bundle = new Bundle();
        bundle.putInt(DialogTagUpdate.KEY_ID_NAME, i);
        bundle.putString(DialogTagUpdate.KEY_OLD_NAME, str);
        this.dlgTagUpdate.setArguments(bundle);
        this.dlgTagUpdate.setTargetFragment(this, 2);
        this.dlgTagUpdate.show(getFragmentManager(), "dlgTagUpdate");
    }

    private void bookmarkShow(int i, int i2, int i3, int i4) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), BookmarkDlg_Activity.class);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2);
        intent.putExtra("child_ID", i4);
        intent.putExtra("group_ID", i3);
        intent.putExtra("isBookmarkStation", true);
        intent.putExtra("noNeedDetectChangesInPref", true);
        startActivityForResult(intent, 3);
    }

    @Override // androidx.fragment.app.Fragment, android.view.View.OnCreateContextMenuListener
    public void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        super.onCreateContextMenu(contextMenu, view, contextMenuInfo);
        getActivity().getMenuInflater().inflate(R.menu.context_menu_groups_stars, contextMenu);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onContextItemSelected(MenuItem menuItem) {
        ExpandableListView.ExpandableListContextMenuInfo expandableListContextMenuInfo = (ExpandableListView.ExpandableListContextMenuInfo) menuItem.getMenuInfo();
        int packedPositionGroup = ExpandableListView.getPackedPositionGroup(expandableListContextMenuInfo.packedPosition);
        int packedPositionChild = ExpandableListView.getPackedPositionChild(expandableListContextMenuInfo.packedPosition);
        Log.d(DB_GBookmarks.LOG_TAG, "Позиция Группы = " + packedPositionGroup);
        Log.d(DB_GBookmarks.LOG_TAG, "Позиция Дитя = " + packedPositionChild);
        Stars_Group stars_Group = this.fromDB_Data.get(packedPositionGroup);
        List<Stars_Child> spisokChildov = stars_Group.getSpisokChildov();
        int itemId = menuItem.getItemId();
        if (itemId != R.id.cntx_menu_group_update) {
            if (itemId != R.id.cntx_menu_stars_delete) {
                return super.onContextItemSelected(menuItem);
            }
            if (packedPositionChild == -1) {
                showAlert_Dialog(stars_Group);
            } else {
                this.bookmarksAdapter.removeOneBookmark_fromOneGroup(spisokChildov.get(packedPositionChild).getId(), stars_Group.getId());
                restartAdapter();
            }
            return true;
        }
        if (packedPositionChild != -1) {
            bookmarkShow(spisokChildov.get(packedPositionChild).getSuraNum(), spisokChildov.get(packedPositionChild).getAyaNum(), stars_Group.getId(), spisokChildov.get(packedPositionChild).getId());
            restartAdapter();
        } else {
            zhdemOtvetOfDialogaUpdate(stars_Group.getId(), stars_Group.getName());
            restartAdapter();
        }
        return true;
    }

    public void showAlert_Dialog(final Stars_Group stars_Group) {
        String str;
        String str2;
        if (stars_Group == null) {
            str2 = "Восстановить из резерва";
            str = "Текущие закладки будут удалены";
        } else {
            str = "\"" + stars_Group.getName() + "\" и её закладки?";
            str2 = "Удалить Группу";
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle(str2);
        builder.setMessage(str);
        builder.setPositiveButton("Да", new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (stars_Group == null) {
                    DB_ImExport.importDB(StarsQuranGroupsChapFragment.this.getActivity(), DB_GBookmarks.DB_NAME);
                } else {
                    StarsQuranGroupsChapFragment.this.bookmarksAdapter.removeOneTag_andAllChilds(stars_Group);
                }
                StarsQuranGroupsChapFragment.this.colapseAllGroups();
                StarsQuranGroupsChapFragment.this.restartAdapter();
            }
        });
        builder.setNegativeButton("Отмена", new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment.6
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        builder.setCancelable(true);
        builder.create().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void colapseAllGroups() {
        int groupCount = this.adapter.getGroupCount();
        for (int i = 0; i < groupCount; i++) {
            this.expandList.collapseGroup(i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void restartAdapter() {
        this.fromDB_Data = this.groupsMaker.sozdaemGruppj(this.sorting_type);
        this.adapter.myRefreshAdapter(this.fromDB_Data);
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i2 == -1) {
            if (i == 1) {
                this.bookmarksAdapter.addTag(intent.getStringExtra("new_tag"));
            } else if (i == 2) {
                String stringExtra = intent.getStringExtra("new_tag");
                int intExtra = intent.getIntExtra(DialogTagUpdate.KEY_ID_NAME, -1);
                if (intExtra != -1) {
                    this.bookmarksAdapter.updateTag(intExtra, stringExtra);
                }
            }
            restartAdapter();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        Log.d(DB_GBookmarks.LOG_TAG, "QuranGroupsChapFragment onStart");
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        Log.d(DB_GBookmarks.LOG_TAG, "QuranGroupsChapFragment onResume");
        if (this.sp_Menu.getBoolean("isGroupsChangedFromContent", false)) {
            restartAdapter();
            offDetectChangesFromContent();
        }
        int i = this.sp_Menu.getInt("lastSura", 1);
        int i2 = this.sp_Menu.getInt("lastAya", 1);
        TextView textView = this.head_tv;
        StringBuilder sb = new StringBuilder();
        sb.append("<b>");
        int i3 = i - 1;
        sb.append(KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration()[i3]);
        sb.append("</b> - ");
        sb.append(KoranResInst.getInstance(getActivity()).getSursTitles_Perevod()[i3]);
        sb.append(" : <small>аят</small> <b>");
        sb.append(i2 + 1);
        sb.append("</b>");
        textView.setText(Html.fromHtml(sb.toString()));
    }

    private void offDetectChangesFromContent() {
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putBoolean("isGroupsChangedFromContent", false);
        edit.commit();
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        Log.d(DB_GBookmarks.LOG_TAG, "QuranGroupsChapFragment onPause");
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        Log.d(DB_GBookmarks.LOG_TAG, "QuranGroupsChapFragment onStop");
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        Log.d(DB_GBookmarks.LOG_TAG, "QuranGroupsChapFragment onDestroyView");
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        this.bookmarksAdapter.closeDB();
        Log.d(DB_GBookmarks.LOG_TAG, "QuranGroupsChapFragment onDestroy");
    }

    @Override // androidx.fragment.app.Fragment
    public void onDetach() {
        super.onDetach();
        Log.d(DB_GBookmarks.LOG_TAG, "QuranGroupsChapFragment onDetach");
    }
}
