package app.sakina.reader.screens;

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
import app.sakina.reader.R;
import app.sakina.reader.adapters.AzkarAddDuaAdapter;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.storage.UserDuaDb;
import app.sakina.reader.dialogs.DialogDuaAddingOne;
import app.sakina.reader.transfer.DbImportExport;
import app.sakina.reader.models.ModelDua;

public class AzkarAddDuaActivity extends AppCompatActivity implements DialogDuaAddingOne.AddingDuaListener {
    private AzkarAddDuaAdapter adapter;
    protected RecyclerView.LayoutManager layoutManager;
    private RecyclerView recyclerView;
    private SearchView searchView;

    @Override
    public void onDuaAddingCancel() {
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.krepost_add_main);
        this.recyclerView = (RecyclerView) findViewById(R.id.rvCurrentTasks);
        this.searchView = (SearchView) findViewById(R.id.searchView);
        this.layoutManager = new LinearLayoutManager(this);
        this.recyclerView.setLayoutManager(this.layoutManager);
        this.adapter = new AzkarAddDuaAdapter(this);
        this.recyclerView.setAdapter(this.adapter);
        Toolbar toolbar = (Toolbar) findViewById(R.id.toolbar);
        if (toolbar != null) {
            toolbar.setTitleTextColor(getResources().getColor(R.color.white));
            setSupportActionBar(toolbar);
        }
        this.searchView.setOnQueryTextListener(new SearchView.OnQueryTextListener() {
            @Override
            public boolean onQueryTextSubmit(String str) {
                return false;
            }

            @Override
            public boolean onQueryTextChange(String str) {
                str.length();
                return false;
            }
        });
        ((FloatingActionButton) findViewById(R.id.fab)).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                DialogDuaAddingOne.newInstance(null).show(AzkarAddDuaActivity.this.getSupportFragmentManager(), "DialogDuaAddingOne");
            }
        });
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.main_krepost_user, menu);
        return super.onCreateOptionsMenu(menu);
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_export_db) {
            AppLog.d(AppLog.MY_LOGS, getDatabasePath(UserDuaDb.DATABASE_NAME).toString());
            DbImportExport.exportDB(this, getDatabasePath(UserDuaDb.DATABASE_NAME).getPath());
        } else if (itemId == R.id.item_import_db) {
            showAlert_Dialog();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public void showAlert_Dialog() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle("Восстановить из резерва");
        builder.setMessage("Текущие закладки будут удалены");
        builder.setPositiveButton("Да", new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface dialogInterface, int i) {
                DbImportExport.importDB(AzkarAddDuaActivity.this, UserDuaDb.DATABASE_NAME);
                AzkarAddDuaActivity.this.adapter.notifyDataSetChanged();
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

    @Override
    protected void onStart() {
        super.onStart();
    }

    @Override
    public void onDuaAdded(ModelDua modelDua) {
        AppLog.d(AppLog.MY_LOGS, "KrepostAddDua_Activity.onDuaAdded(ModelDua newDua)");
        this.adapter.addDua(modelDua, true);
    }

    @Override
    public void onDuaEdited(ModelDua modelDua) {
        AppLog.d(AppLog.MY_LOGS, "KrepostAddDua_Activity.onDuaEdited(ModelDua updatedDua)");
        this.adapter.updateDua(modelDua);
        this.adapter.updateDB(modelDua);
    }
}
