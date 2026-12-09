package app.sakina.reader.screens;

import android.os.Bundle;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import app.sakina.reader.R;
import app.sakina.reader.fragments.SavedTabsColorsFragment;

public class BoxHostActivity extends FragmentActivity {
    FragmentTransaction fTrans;
    Fragment fragBuf;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.frag_one_box);
        getWindow().setFlags(1024, 1024);
        int intExtra = getIntent().getIntExtra("openFragment", -1);
        if (intExtra == -1) {
            finish();
        }
        if (intExtra == 1) {
            this.fragBuf = new SavedTabsColorsFragment();
        }
        showFrag();
    }

    private void showFrag() {
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.frgmBox, this.fragBuf);
        this.fTrans.commit();
    }
}
