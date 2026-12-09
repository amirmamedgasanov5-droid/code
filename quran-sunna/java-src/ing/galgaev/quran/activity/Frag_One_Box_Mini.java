package ing.galgaev.quran.activity;

import android.content.Intent;
import android.graphics.Point;
import android.os.Build;
import android.os.Bundle;
import android.view.Display;
import android.view.WindowManager;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.FragmentTransaction;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.fragments.KrepostAllListFragment;

/* loaded from: classes.dex */
public class Frag_One_Box_Mini extends AppCompatActivity {
    public static String CONTENT_VERSION = "contentWindow";
    private String contVersion;
    FragmentTransaction fTrans;
    private String otKogoPrishol;

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        activityWindowParams();
        setContentView(R.layout.frag_box_mini);
        getWindow().setFlags(1024, 1024);
        Intent intent = getIntent();
        this.contVersion = intent.getStringExtra(CONTENT_VERSION);
        this.otKogoPrishol = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        if (bundle == null) {
            openKrepMoreList();
        }
    }

    private void openKrepMoreList() {
        KrepostAllListFragment newInstance = KrepostAllListFragment.newInstance(this.contVersion);
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.frgmBox, newInstance);
        this.fTrans.commit();
    }

    private void activityWindowParams() {
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        int i = point.x;
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.transparent));
        }
        getWindow().setFlags(2, 2);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        isLandScape();
        attributes.height = -2;
        attributes.width = (int) (i * 0.9f);
        attributes.alpha = 1.0f;
        attributes.dimAmount = 0.5f;
        getWindow().setAttributes(attributes);
        setFinishOnTouchOutside(true);
    }

    public boolean isLandScape() {
        int rotation = ((WindowManager) getSystemService("window")).getDefaultDisplay().getRotation();
        return rotation == 1 || rotation == 3;
    }
}
