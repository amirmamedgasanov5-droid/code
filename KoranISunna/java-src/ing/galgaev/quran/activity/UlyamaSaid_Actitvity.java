package ing.galgaev.quran.activity;

import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Point;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.text.Html;
import android.text.method.LinkMovementMethod;
import android.view.Display;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.core.view.GestureDetectorCompat;
import androidx.core.view.ViewCompat;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.intrface.DetectSwipeDirectionActivity;
import ing.galgaev.quran.menu.MenuF_Fonts;
import java.util.Random;

/* loaded from: classes.dex */
public class UlyamaSaid_Actitvity extends AppCompatActivity implements View.OnClickListener, SharedPreferences.OnSharedPreferenceChangeListener, DetectSwipeDirectionActivity {
    private static String LOG_TAG = "myLogs";
    public static String TXT_INX_EXTRA = "txt_inx";
    private String[] arrPhrase;
    private FrameLayout flBaseBack;
    private GestureDetectorCompat gestureDetectorCompat = null;
    int inxTxt;
    private RelativeLayout root;
    private SharedPreferences sPref;
    private TextView tvUlyama;

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        Log.d(LOG_TAG, "ShowOther onDestroy");
        super.onDestroy();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        activityWindowParams();
        this.inxTxt = getIntent().getIntExtra(TXT_INX_EXTRA, 1);
        setContentView(R.layout.ulyama);
        this.root = (RelativeLayout) findViewById(R.id.rlUlyamaRoot);
        this.arrPhrase = getResources().getStringArray(R.array.kalama_ulyama);
        this.tvUlyama = (TextView) findViewById(R.id.tvMessage);
        this.tvUlyama.setTypeface(Typeface.createFromAsset(getAssets(), MenuF_Fonts.RU_FONT_15));
        this.tvUlyama.setMovementMethod(LinkMovementMethod.getInstance());
        final ImageView imageView = (ImageView) findViewById(R.id.ivRefresh);
        imageView.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.UlyamaSaid_Actitvity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                UlyamaSaid_Actitvity.this.setNewText();
            }
        });
        setNewText();
        this.tvUlyama.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.UlyamaSaid_Actitvity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                imageView.setVisibility(4);
                UlyamaSaid_Actitvity.this.tvUlyama.postDelayed(new Runnable() { // from class: ing.galgaev.quran.activity.UlyamaSaid_Actitvity.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        UlyamaSaid_Actitvity.this.sharePic();
                    }
                }, 200L);
                UlyamaSaid_Actitvity.this.tvUlyama.postDelayed(new Runnable() { // from class: ing.galgaev.quran.activity.UlyamaSaid_Actitvity.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        imageView.setVisibility(0);
                    }
                }, 800L);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setNewText() {
        String[] strArr = this.arrPhrase;
        this.tvUlyama.setText(Html.fromHtml(strArr[getRandomInt(strArr.length)]));
    }

    @Override // ing.galgaev.quran.intrface.DetectSwipeDirectionActivity
    public void swipe() {
        setNewText();
    }

    @Override // ing.galgaev.quran.intrface.DetectSwipeDirectionActivity
    public void singleTap() {
        sharePic();
    }

    @Override // ing.galgaev.quran.intrface.DetectSwipeDirectionActivity
    public void doubleTap() {
        sharePic();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sharePic() {
        RelativeLayout relativeLayout = this.root;
        Bitmap createBitmap = Bitmap.createBitmap(relativeLayout.getWidth(), relativeLayout.getHeight(), Bitmap.Config.ARGB_8888);
        relativeLayout.draw(new Canvas(createBitmap));
        SharingCommon.sharePic(this, createBitmap, "ulyama_share.png");
    }

    private static int getRandomInt(int i) {
        return new Random().nextInt(i);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        view.getId();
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

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(LOG_TAG, "-+-+-+- ShowOther onSharedPreferenceChanged " + str);
        if (!PrefFastFonts.isLocalWorkPref(str) && str.equals(PrefFastBack.KEY_FON)) {
            setGradientBack(sharedPreferences.getInt(str, R.drawable.show_other_back));
        }
    }

    public void setGradientBack(int i) {
        float[] convertRGBtoHSV = PrefColorChoose.convertRGBtoHSV(i);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{Color.HSVToColor(new float[]{convertRGBtoHSV[0], convertRGBtoHSV[1], convertRGBtoHSV[2] - 0.1f}), i});
        gradientDrawable.setCornerRadius(55.0f);
        gradientDrawable.setStroke(1, ViewCompat.MEASURED_STATE_MASK);
        this.flBaseBack.setBackground(gradientDrawable);
        this.sPref.edit().putInt(PrefFastBack.KEY_FON, i).apply();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        Log.d(LOG_TAG, "ShowOther onSaveInstanceState");
    }

    @Override // android.app.Activity
    protected void onRestart() {
        super.onRestart();
        Log.d(LOG_TAG, "ShowOther: onRestart()");
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        Log.d(LOG_TAG, "ShowOther: onStart()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        Log.d(LOG_TAG, "ShowOther onResume()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        Log.d(LOG_TAG, "ShowOther: onPause()");
        super.onPause();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        Log.d(LOG_TAG, "ShowOther onSTOP()");
        super.onStop();
    }
}
