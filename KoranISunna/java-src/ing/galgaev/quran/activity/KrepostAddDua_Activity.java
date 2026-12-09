package ing.galgaev.quran.activity;

import android.content.DialogInterface;
import android.os.Bundle;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.SearchView;
import androidx.appcompat.widget.Toolbar;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.KrepostAddDuaAdapter;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.database.DB_Dua_Add;
import ing.galgaev.quran.dialog.DialogDuaAddingOne;
import ing.galgaev.quran.iodata.DB_ImExport;
import ing.galgaev.quran.objects.ModelDua;

/* loaded from: classes.dex */
public class KrepostAddDua_Activity extends AppCompatActivity implements DialogDuaAddingOne.AddingDuaListener {
    private KrepostAddDuaAdapter adapter;
    protected RecyclerView.LayoutManager layoutManager;
    private RecyclerView recyclerView;
    private SearchView searchView;

    @Override // ing.galgaev.quran.dialog.DialogDuaAddingOne.AddingDuaListener
    public void onDuaAddingCancel() {
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.krepost_add_main);
        this.recyclerView = (RecyclerView) findViewById(R.id.rvCurrentTasks);
        this.searchView = (SearchView) findViewById(R.id.searchView);
        this.layoutManager = new LinearLayoutManager(this);
        this.recyclerView.setLayoutManager(this.layoutManager);
        this.adapter = new KrepostAddDuaAdapter(this);
        this.recyclerView.setAdapter(this.adapter);
        Toolbar toolbar = (Toolbar) findViewById(R.id.toolbar);
        if (toolbar != null) {
            toolbar.setTitleTextColor(getResources().getColor(R.color.white));
            setSupportActionBar(toolbar);
        }
        this.searchView.setOnQueryTextListener(new SearchView.OnQueryTextListener() { // from class: ing.galgaev.quran.activity.KrepostAddDua_Activity.1
            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextSubmit(String str) {
                return false;
            }

            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextChange(String str) {
                str.length();
                return false;
            }
        });
        ((FloatingActionButton) findViewById(R.id.fab)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.KrepostAddDua_Activity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                DialogDuaAddingOne.newInstance(null).show(KrepostAddDua_Activity.this.getSupportFragmentManager(), "DialogDuaAddingOne");
            }
        });
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.main_krepost_user, menu);
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_export_db) {
            Log.d(Log.MY_LOGS, getDatabasePath(DB_Dua_Add.DATABASE_NAME).toString());
            DB_ImExport.exportDB(this, getDatabasePath(DB_Dua_Add.DATABASE_NAME).getPath());
        } else if (itemId == R.id.item_import_db) {
            showAlert_Dialog();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public void showAlert_Dialog() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle("Восстановить из резерва");
        builder.setMessage("Текущие закладки будут удалены");
        builder.setPositiveButton("Да", new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.activity.KrepostAddDua_Activity.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                DB_ImExport.importDB(KrepostAddDua_Activity.this, DB_Dua_Add.DATABASE_NAME);
                KrepostAddDua_Activity.this.adapter.notifyDataSetChanged();
            }
        });
        builder.setNegativeButton("Отмена", new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.activity.KrepostAddDua_Activity.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        builder.setCancelable(true);
        builder.create().show();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
    }

    @Override // ing.galgaev.quran.dialog.DialogDuaAddingOne.AddingDuaListener
    public void onDuaAdded(ModelDua modelDua) {
        Log.d(Log.MY_LOGS, "KrepostAddDua_Activity.onDuaAdded(ModelDua newDua)");
        this.adapter.addDua(modelDua, true);
    }

    @Override // ing.galgaev.quran.dialog.DialogDuaAddingOne.AddingDuaListener
    public void onDuaEdited(ModelDua modelDua) {
        Log.d(Log.MY_LOGS, "KrepostAddDua_Activity.onDuaEdited(ModelDua updatedDua)");
        this.adapter.updateDua(modelDua);
        this.adapter.updateDB(modelDua);
    }
}
