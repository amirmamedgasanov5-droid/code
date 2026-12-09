package app.sakina.reader.screens;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.view.ViewCompat;
import app.sakina.reader.R;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.StartQuranMode;

public class ColorChooserActivity extends AppCompatActivity implements View.OnTouchListener {
    static final String KEY_COLOR_CHANGE = "newColorView";
    View colorPreview;
    float[] hsvColor;
    String keyColor;
    private float nowSaturation;
    private float nowValue;
    SharedPreferences sPref;
    View saturationView;
    int nowColor = 179;
    float defSaturation = 0.85f;

    public ColorChooserActivity() {
        float f = this.defSaturation;
        this.nowSaturation = f;
        this.nowValue = 1.0f;
        this.hsvColor = new float[]{174.0f, f, 1.0f};
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.choose_color);
        setFinishOnTouchOutside(true);
        Intent intent = getIntent();
        String stringExtra = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        this.keyColor = intent.getStringExtra(KEY_COLOR_CHANGE);
        this.sPref = getSharedPreferences(stringExtra, 0);
        this.colorPreview = findViewById(R.id.v_color_result);
        this.saturationView = findViewById(R.id.v_saturation);
        this.saturationView.setOnTouchListener(this);
        this.nowColor = this.sPref.getInt(this.keyColor, ViewCompat.MEASURED_STATE_MASK);
        setPreviewColorUI(this.nowColor);
        setSaturationGradientUI(this.nowColor);
        findViewById(R.id.v_big_bottom).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                ColorChooserActivity.this.finish();
            }
        });
    }

    @Override
    public boolean onTouch(View view, MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0 && actionMasked != 1) {
            if (actionMasked == 2) {
                AppLog.d(AppLog.MY_LOGS, " X - " + x);
                int width = view.getWidth() / 2;
                if (x > 0.0f && y > 0.0f && x < view.getWidth() && y < view.getHeight()) {
                    setColorFromSaturationLine(loadBitmapFromView(view).getPixel((int) x, (int) y));
                }
            } else if (actionMasked != 5) {
            }
        }
        return true;
    }

    public static Bitmap loadBitmapFromView(View view) {
        Bitmap createBitmap = Bitmap.createBitmap(view.getWidth(), view.getHeight(), Bitmap.Config.ARGB_8888);
        view.draw(new Canvas(createBitmap));
        return createBitmap;
    }

    public static float[] convertRGBtoHSV(int i) {
        float[] fArr = new float[3];
        Color.RGBToHSV(Color.red(i), Color.green(i), Color.blue(i), fArr);
        return fArr;
    }

    public void setColorFromSaturationLine(int i) {
        setPreviewColorUI(i);
        saveToPref(i);
    }

    public void setColorFromColorsLine(int i) {
        setSaturationGradientUI(i);
        setPreviewColorUI(i);
        saveToPref(i);
    }

    public void saveToPref(int i) {
        this.hsvColor = convertRGBtoHSV(i);
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt(this.keyColor, i);
        edit.commit();
    }

    public void setPreviewColorUI(int i) {
        this.colorPreview.setBackgroundColor(i);
    }

    public void setSaturationGradientUI(int i) {
        this.saturationView.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{ViewCompat.MEASURED_STATE_MASK, i, -1}));
    }
}
