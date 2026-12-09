package ing.galgaev.quran.text;

import android.content.Context;
import android.text.Layout;
import android.text.Spanned;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatTextView;

/** Текстовое поле для арабского письма: выделение слов по касанию и межстрочный интервал. */
public class TLabel extends AppCompatTextView {
    private Spanned spanned;

    public TLabel(Context context) {
        super(context);
    }

    public TLabel(Context context, AttributeSet attrs) {
        super(context, attrs);
    }

    public TLabel(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
    }

    public void setSpanned(Spanned text) {
        this.spanned = text;
        setText(text);
    }

    public Spanned getSpanned() {
        return spanned;
    }

    public void setLineHeightMultiplier(float multiplier) {
        setLineSpacing(0f, Math.max(0.5f, multiplier));
    }

    public void setExtraLineSpacing(float extra) {
        setLineSpacing(extra, 1f);
    }

    /** Индекс символа под точкой касания или -1. */
    public int hitTestPosition(float x, float y) {
        Layout layout = getLayout();
        if (layout == null) {
            return -1;
        }
        float px = x - getTotalPaddingLeft();
        float py = y - getTotalPaddingTop();
        if (py < 0 || py > layout.getHeight()) {
            return -1;
        }
        int line = layout.getLineForVertical((int) py);
        return layout.getOffsetForHorizontal(line, px);
    }
}
