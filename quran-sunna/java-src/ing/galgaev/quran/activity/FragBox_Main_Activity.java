package ing.galgaev.quran.activity;

import android.os.Bundle;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import ing.galgaev.quran.R;
import ing.galgaev.quran.fragments.ZakladkiTabsColorsFragment;

/* loaded from: classes.dex */
public class FragBox_Main_Activity extends FragmentActivity {
    FragmentTransaction fTrans;
    Fragment fragBuf;

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.frag_one_box);
        getWindow().setFlags(1024, 1024);
        int intExtra = getIntent().getIntExtra("openFragment", -1);
        if (intExtra == -1) {
            finish();
        }
        if (intExtra == 1) {
            this.fragBuf = new ZakladkiTabsColorsFragment();
        }
        showFrag();
    }

    private void showFrag() {
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.frgmBox, this.fragBuf);
        this.fTrans.commit();
    }
}
