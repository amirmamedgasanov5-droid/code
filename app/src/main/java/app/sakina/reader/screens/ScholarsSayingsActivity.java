package app.sakina.reader.screens;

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
import app.sakina.reader.R;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.SharingCommon;
import app.sakina.reader.contracts.DetectSwipeDirectionActivity;
import app.sakina.reader.settings.SettingsFonts;
import java.util.Random;

public class ScholarsSayingsActivity extends AppCompatActivity implements View.OnClickListener, SharedPreferences.OnSharedPreferenceChangeListener, DetectSwipeDirectionActivity {
    private static String LOG_TAG = "myLogs";
    public static String TXT_INX_EXTRA = "txt_inx";
    private String[] arrPhrase;
    private FrameLayout flBaseBack;
    private GestureDetectorCompat gestureDetectorCompat = null;
    int inxTxt;
    private RelativeLayout root;
    private SharedPreferences sPref;
    private TextView tvUlyama;

    @Override
    protected void onDestroy() {
        AppLog.d(LOG_TAG, "ShowOther onDestroy");
        super.onDestroy();
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        activityWindowParams();
        this.inxTxt = getIntent().getIntExtra(TXT_INX_EXTRA, 1);
        setContentView(R.layout.ulyama);
        this.root = (RelativeLayout) findViewById(R.id.rlUlyamaRoot);
        this.arrPhrase = getResources().getStringArray(R.array.kalama_ulyama);
        this.tvUlyama = (TextView) findViewById(R.id.tvMessage);
        this.tvUlyama.setTypeface(Typeface.createFromAsset(getAssets(), SettingsFonts.RU_FONT_15));
        this.tvUlyama.setMovementMethod(LinkMovementMethod.getInstance());
        final ImageView imageView = (ImageView) findViewById(R.id.ivRefresh);
        imageView.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                ScholarsSayingsActivity.this.setNewText();
            }
        });
        setNewText();
        this.tvUlyama.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                imageView.setVisibility(4);
                ScholarsSayingsActivity.this.tvUlyama.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        ScholarsSayingsActivity.this.sharePic();
                    }
                }, 200L);
                ScholarsSayingsActivity.this.tvUlyama.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        imageView.setVisibility(0);
                    }
                }, 800L);
            }
        });
    }

    public void setNewText() {
        String[] strArr = this.arrPhrase;
        this.tvUlyama.setText(Html.fromHtml(strArr[getRandomInt(strArr.length)]));
    }

    @Override
    public void swipe() {
        setNewText();
    }

    @Override
    public void singleTap() {
        sharePic();
    }

    @Override
    public void doubleTap() {
        sharePic();
    }

    public void sharePic() {
        RelativeLayout relativeLayout = this.root;
        Bitmap createBitmap = Bitmap.createBitmap(relativeLayout.getWidth(), relativeLayout.getHeight(), Bitmap.Config.ARGB_8888);
        relativeLayout.draw(new Canvas(createBitmap));
        SharingCommon.sharePic(this, createBitmap, "ulyama_share.png");
    }

    private static int getRandomInt(int i) {
        return new Random().nextInt(i);
    }

    @Override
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

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        AppLog.d(LOG_TAG, "-+-+-+- ShowOther onSharedPreferenceChanged " + str);
        if (!QuickFontsActivity.isLocalWorkPref(str) && str.equals(QuickBackgroundActivity.KEY_FON)) {
            setGradientBack(sharedPreferences.getInt(str, R.drawable.show_other_back));
        }
    }

    public void setGradientBack(int i) {
        float[] convertRGBtoHSV = ColorChooserActivity.convertRGBtoHSV(i);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{Color.HSVToColor(new float[]{convertRGBtoHSV[0], convertRGBtoHSV[1], convertRGBtoHSV[2] - 0.1f}), i});
        gradientDrawable.setCornerRadius(55.0f);
        gradientDrawable.setStroke(1, ViewCompat.MEASURED_STATE_MASK);
        this.flBaseBack.setBackground(gradientDrawable);
        this.sPref.edit().putInt(QuickBackgroundActivity.KEY_FON, i).apply();
    }

    @Override
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        AppLog.d(LOG_TAG, "ShowOther onSaveInstanceState");
    }

    @Override
    protected void onRestart() {
        super.onRestart();
        AppLog.d(LOG_TAG, "ShowOther: onRestart()");
    }

    @Override
    protected void onStart() {
        super.onStart();
        AppLog.d(LOG_TAG, "ShowOther: onStart()");
    }

    @Override
    protected void onResume() {
        super.onResume();
        AppLog.d(LOG_TAG, "ShowOther onResume()");
    }

    @Override
    protected void onPause() {
        AppLog.d(LOG_TAG, "ShowOther: onPause()");
        super.onPause();
    }

    @Override
    protected void onStop() {
        AppLog.d(LOG_TAG, "ShowOther onSTOP()");
        super.onStop();
    }
}
