package app.sakina.reader.settings;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Typeface;
import android.preference.Preference;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import app.sakina.reader.R;

/** Integer preference edited with a slider and a live value label. */
public class SliderPreference extends Preference implements SeekBar.OnSeekBarChangeListener {
    private int max;
    private int min;
    private int value;
    private final String before;
    private final String after;
    private TextView label;

    public SliderPreference(Context context, AttributeSet attrs) {
        super(context, attrs);
        max = attrs.getAttributeIntValue("http://schemas.android.com/apk/res/android", "max", 100);
        value = attrs.getAttributeIntValue("http://schemas.android.com/apk/res/android", "defaultValue", 0);
        TypedArray a = context.obtainStyledAttributes(attrs, R.styleable.SliderPreference);
        min = a.getInt(R.styleable.SliderPreference_seekMin, 0);
        String b = a.getString(R.styleable.SliderPreference_unitsBefore);
        String f = a.getString(R.styleable.SliderPreference_unitsAfter);
        a.recycle();
        before = b == null ? "" : b;
        after = f == null ? "" : f;
    }

    @Override
    protected View onCreateView(ViewGroup parent) {
        Context c = getContext();
        LinearLayout box = new LinearLayout(c);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = (int) (16 * c.getResources().getDisplayMetrics().density);
        box.setPadding(pad, pad / 2, pad, pad / 2);
        TextView title = new TextView(c);
        title.setText(getTitle());
        title.setTypeface(Typeface.DEFAULT_BOLD);
        label = new TextView(c);
        label.setGravity(Gravity.START);
        SeekBar bar = new SeekBar(c);
        bar.setMax(max - min);
        value = getPersistedInt(value);
        bar.setProgress(value - min);
        bar.setOnSeekBarChangeListener(this);
        box.addView(title);
        box.addView(label);
        box.addView(bar);
        render();
        return box;
    }

    private void render() {
        if (label != null) label.setText(before + value + after);
    }

    @Override
    public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
        value = progress + min;
        render();
        if (fromUser) {
            persistInt(value);
            callChangeListener(Integer.valueOf(value));
        }
    }

    @Override public void onStartTrackingTouch(SeekBar bar) { }
    @Override public void onStopTrackingTouch(SeekBar bar) { }
}
