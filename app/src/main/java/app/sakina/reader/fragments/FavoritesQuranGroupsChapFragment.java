package app.sakina.reader.fragments;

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
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.R;
import app.sakina.reader.screens.BookmarkDialogActivity;
import app.sakina.reader.screens.AyahGroupsActivity;
import app.sakina.reader.adapters.QuranFavoritesTagsExpandableListAdapter;
import app.sakina.reader.bookmarks.BookmarksDBAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.bookmarks.MakeBookmarkGroupsArray;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.dialogs.DialogGoTo;
import app.sakina.reader.dialogs.DialogTagAdd;
import app.sakina.reader.dialogs.DialogTagUpdate;
import app.sakina.reader.transfer.DbImportExport;
import app.sakina.reader.models.PanelLayout;
import app.sakina.reader.models.FavoriteChild;
import app.sakina.reader.models.FavoriteGroup;
import app.sakina.reader.widgets.ToastBar;
import java.util.ArrayList;
import java.util.List;

public class FavoritesQuranGroupsChapFragment extends Fragment {
    private static final int REQUEST_ADD_TAG_DAIALOG = 1;
    private static final int REQUEST_TAG_ACTIVITY = 3;
    private static final int REQUEST_UPDATE_TAG_DAIALOG = 2;
    private QuranFavoritesTagsExpandableListAdapter adapter;
    BookmarksDBAdapter bookmarksAdapter;
    DialogFragment dlgGoTo;
    DialogFragment dlgTagAdd;
    DialogFragment dlgTagUpdate;
    private ExpandableListView expandList;
    private ArrayList<FavoriteGroup> fromDB_Data;
    MakeBookmarkGroupsArray groupsMaker;
    TextView head_tv;
    SharedPreferences sp_Menu;
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    private int sorting_type = 2;
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() {
        @Override
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            FavoritesQuranGroupsChapFragment.this.startGropsList(i, i2);
            return false;
        }
    };

    @Override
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

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_list_expandable, viewGroup, false);
        this.expandList = (ExpandableListView) inflate.findViewById(R.id.Stars_exp_list);
        HeaderForELV(layoutInflater);
        if (Build.VERSION.SDK_INT >= 21) {
            this.expandList.setNestedScrollingEnabled(true);
        }
        this.adapter = new QuranFavoritesTagsExpandableListAdapter(getActivity(), this.fromDB_Data);
        this.expandList.setAdapter(this.adapter);
        this.expandList.setOnChildClickListener(this.childClick);
        registerForContextMenu(this.expandList);
        setHasOptionsMenu(true);
        return inflate;
    }

    private void HeaderForELV(LayoutInflater layoutInflater) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_header_item, (ViewGroup) null);
        this.head_tv = (TextView) inflate.findViewById(R.id.tv_lastpos_Names);
        inflate.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                Intent intent = new Intent();
                intent.setClass(FavoritesQuranGroupsChapFragment.this.getActivity(), SurahListScreen.class);
                intent.putExtra("nomerSuri", FavoritesQuranGroupsChapFragment.this.sp_Menu.getInt("lastSura", 1));
                intent.putExtra("nomerAya", FavoritesQuranGroupsChapFragment.this.sp_Menu.getInt("lastAya", 1));
                FavoritesQuranGroupsChapFragment.this.startActivity(intent);
            }
        });
        this.expandList.addHeaderView(inflate);
    }

    public void startGropsList(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), AyahGroupsActivity.class);
        intent.putParcelableArrayListExtra("contentData", this.fromDB_Data);
        intent.putExtra("nPage", i);
        intent.putExtra("nListElement", i2);
        intent.putExtra("nSortingType", this.sorting_type);
        startActivity(intent);
    }

    @Override
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.stars_groups, menu);
        menu.findItem(R.id.item_sorting_alphabet).setChecked(true);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_add_dua_db /* 2131296539 */:
                if (this.bookmarksAdapter.get_Group_ID_by_name(BookmarksDb.TagsTable.ADD_DUA_TAG) != -1) {
                    new ToastBar(getActivity(), "Группа добавлена ранее");
                    return super.onOptionsItemSelected(menuItem);
                }
                final ProgressDialog progressDialog = new ProgressDialog(getActivity());
                progressDialog.setTitle(PanelLayout.BOOKMARKS);
                progressDialog.setMessage("Дуа - Добавляю группу...");
                progressDialog.setCancelable(false);
                progressDialog.show();
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        FavoritesQuranGroupsChapFragment.this.bookmarksAdapter.addDuas();
                        FavoritesQuranGroupsChapFragment.this.getActivity().runOnUiThread(new Thread(new Runnable() {
                            @Override
                            public void run() {
                                progressDialog.dismiss();
                                FavoritesQuranGroupsChapFragment.this.colapseAllGroups();
                                FavoritesQuranGroupsChapFragment.this.restartAdapter();
                            }
                        }));
                    }
                }).start();
                break;
            case R.id.item_add_rukia_db /* 2131296541 */:
                if (this.bookmarksAdapter.get_Group_ID_by_name(BookmarksDb.TagsTable.ADD_RUKIA_TAG) != -1) {
                    new ToastBar(getActivity(), "Группа добавлена ранее");
                    return super.onOptionsItemSelected(menuItem);
                }
                final ProgressDialog progressDialog2 = new ProgressDialog(getActivity());
                progressDialog2.setTitle(PanelLayout.BOOKMARKS);
                progressDialog2.setMessage("Рукъя - Добавляю группу...");
                progressDialog2.setCancelable(false);
                progressDialog2.show();
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        FavoritesQuranGroupsChapFragment.this.bookmarksAdapter.addRukia();
                        FavoritesQuranGroupsChapFragment.this.getActivity().runOnUiThread(new Thread(new Runnable() {
                            @Override
                            public void run() {
                                progressDialog2.dismiss();
                                FavoritesQuranGroupsChapFragment.this.colapseAllGroups();
                                FavoritesQuranGroupsChapFragment.this.restartAdapter();
                            }
                        }));
                    }
                }).start();
                break;
            case R.id.item_add_tag /* 2131296543 */:
                zhdemOtvetOfDialoga();
                break;
            case R.id.item_export_db /* 2131296556 */:
                DbImportExport.exportDB(getActivity(), getActivity().getDatabasePath(BookmarksDb.DB_NAME).toString());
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
        intent.setClass(getActivity(), BookmarkDialogActivity.class);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2);
        intent.putExtra("child_ID", i4);
        intent.putExtra("group_ID", i3);
        intent.putExtra("isBookmarkStation", true);
        intent.putExtra("noNeedDetectChangesInPref", true);
        startActivityForResult(intent, 3);
    }

    @Override
    public void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        super.onCreateContextMenu(contextMenu, view, contextMenuInfo);
        getActivity().getMenuInflater().inflate(R.menu.context_menu_groups_stars, contextMenu);
    }

    @Override
    public boolean onContextItemSelected(MenuItem menuItem) {
        ExpandableListView.ExpandableListContextMenuInfo expandableListContextMenuInfo = (ExpandableListView.ExpandableListContextMenuInfo) menuItem.getMenuInfo();
        int packedPositionGroup = ExpandableListView.getPackedPositionGroup(expandableListContextMenuInfo.packedPosition);
        int packedPositionChild = ExpandableListView.getPackedPositionChild(expandableListContextMenuInfo.packedPosition);
        AppLog.d(BookmarksDb.LOG_TAG, "Позиция Группы = " + packedPositionGroup);
        AppLog.d(BookmarksDb.LOG_TAG, "Позиция Дитя = " + packedPositionChild);
        FavoriteGroup stars_Group = this.fromDB_Data.get(packedPositionGroup);
        List<FavoriteChild> spisokChildov = stars_Group.getSpisokChildov();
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

    public void showAlert_Dialog(final FavoriteGroup stars_Group) {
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
        builder.setPositiveButton("Да", new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface dialogInterface, int i) {
                if (stars_Group == null) {
                    DbImportExport.importDB(FavoritesQuranGroupsChapFragment.this.getActivity(), BookmarksDb.DB_NAME);
                } else {
                    FavoritesQuranGroupsChapFragment.this.bookmarksAdapter.removeOneTag_andAllChilds(stars_Group);
                }
                FavoritesQuranGroupsChapFragment.this.colapseAllGroups();
                FavoritesQuranGroupsChapFragment.this.restartAdapter();
            }
        });
        builder.setNegativeButton("Отмена", new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        builder.setCancelable(true);
        builder.create().show();
    }

    public void colapseAllGroups() {
        int groupCount = this.adapter.getGroupCount();
        for (int i = 0; i < groupCount; i++) {
            this.expandList.collapseGroup(i);
        }
    }

    public void restartAdapter() {
        this.fromDB_Data = this.groupsMaker.sozdaemGruppj(this.sorting_type);
        this.adapter.myRefreshAdapter(this.fromDB_Data);
    }

    @Override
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

    @Override
    public void onStart() {
        super.onStart();
        AppLog.d(BookmarksDb.LOG_TAG, "QuranGroupsChapFragment onStart");
    }

    @Override
    public void onResume() {
        super.onResume();
        AppLog.d(BookmarksDb.LOG_TAG, "QuranGroupsChapFragment onResume");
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
        sb.append(QuranTextProvider.getInstance(getActivity()).getSursTitles_Transliteration()[i3]);
        sb.append("</b> - ");
        sb.append(QuranTextProvider.getInstance(getActivity()).getSursTitles_Perevod()[i3]);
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

    @Override
    public void onPause() {
        super.onPause();
        AppLog.d(BookmarksDb.LOG_TAG, "QuranGroupsChapFragment onPause");
    }

    @Override
    public void onStop() {
        super.onStop();
        AppLog.d(BookmarksDb.LOG_TAG, "QuranGroupsChapFragment onStop");
    }

    @Override
    public void onDestroyView() {
        super.onDestroyView();
        AppLog.d(BookmarksDb.LOG_TAG, "QuranGroupsChapFragment onDestroyView");
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        this.bookmarksAdapter.closeDB();
        AppLog.d(BookmarksDb.LOG_TAG, "QuranGroupsChapFragment onDestroy");
    }

    @Override
    public void onDetach() {
        super.onDetach();
        AppLog.d(BookmarksDb.LOG_TAG, "QuranGroupsChapFragment onDetach");
    }
}
