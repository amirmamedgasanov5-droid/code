package app.sakina.reader.fragments;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.ImmersiveScreen;
import app.sakina.reader.R;
import app.sakina.reader.screens.MessageScreen;
import app.sakina.reader.adapters.FocusReadingListAdapter;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.widgets.ToastBar;
import app.sakina.reader.services.ExtraPlayerService;

public class FocusReadingListFragment extends Fragment implements AdapterClickListener {
    public static final String NICE_READ_FRAG = "nice_read_target";
    private static final String NICE_READ_MSG = "showMessageNiceRead";
    private SharedPreferences sp_Menu;
    String[] values;

    private String getChtecTitle(String str) {
        return "";
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.values = getResources().getStringArray(R.array.nice_read_collection);
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        recyclerView.setAdapter(new FocusReadingListAdapter(getActivity(), this.values, this));
        this.sp_Menu = getActivity().getSharedPreferences("pref_Quran_Visual", 0);
        setHasOptionsMenu(true);
        perviiPuskCheck();
        return recyclerView;
    }

    private void perviiPuskCheck() {
        if (this.sp_Menu.getInt(NICE_READ_MSG, 0) == 0) {
            SharedPreferences.Editor edit = this.sp_Menu.edit();
            edit.putInt(NICE_READ_MSG, 1);
            edit.commit();
            showMessage();
        }
    }

    @Override
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.nice_read, menu);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        new Intent();
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_download) {
            new ToastBar(getActivity(), "Находится в разработке", 80, ExtraPlayerService.PLAYER_REPEAT_OFF_STATUS);
        } else if (itemId == R.id.item_warning) {
            showMessage();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void showMessage() {
        Intent intent = new Intent();
        intent.setClass(getActivity(), MessageScreen.class);
        intent.putExtra(NICE_READ_FRAG, true);
        startActivity(intent);
    }

    public void showToast(int i) {
        Toast makeText = Toast.makeText(getActivity().getApplicationContext(), getChtecTitle(this.values[i]), 1);
        makeText.setGravity(17, 0, 0);
        makeText.show();
    }

    @Override
    public void simpleClick(int i, View view) {
        String str = this.values[i];
        int indexOf = str.indexOf(":");
        int parseInt = Integer.parseInt(str.substring(0, indexOf));
        int indexOf2 = str.indexOf("–");
        int parseInt2 = Integer.parseInt(str.substring(indexOf + 1, indexOf2));
        int indexOf3 = str.indexOf("*");
        int parseInt3 = Integer.parseInt(str.substring(indexOf2 + 1, indexOf3));
        int indexOf4 = str.indexOf("#");
        String substring = str.substring(indexOf3 + 1, indexOf4);
        int parseInt4 = Integer.parseInt(str.substring(indexOf4 + 1, str.indexOf("%")));
        Intent intent = new Intent();
        intent.setClass(getActivity(), ImmersiveScreen.class);
        intent.putExtra("nomerSuri", parseInt);
        intent.putExtra("nomerAya", parseInt2);
        intent.putExtra("nomerAyaEND", parseInt3);
        intent.putExtra("chtecQurana", substring);
        intent.putExtra("rolikBackVer", parseInt4);
        startActivity(intent);
    }

    @Override
    public void longClick(int i, View view) {
        showToast(i);
    }
}
