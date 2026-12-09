package app.sakina.reader.tabs;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;

/** Прокручиваемая полоса вкладок с индикатором, связанная с ViewPager. */
public class SlidingTabLayout extends HorizontalScrollView {
    public interface TabColorizer {
        int getIndicatorColor(int position);

        int getDividerColor(int position);
    }

    private static final int INDICATOR_HEIGHT_DP = 3;
    private static final int DEFAULT_INDICATOR = 0x334E9A5A;

    private final LinearLayout strip;
    private final Paint indicatorPaint = new Paint();
    private final float density;
    private ViewPager pager;
    private TabColorizer colorizer;
    private boolean distributeEvenly;
    private boolean light;

    /** Use theme-aware dark/light labels and a green selected state (for bars on a surface background). */
    public void setLightStyle() {
        light = true;
        invalidate();
    }

    private int labelColor(boolean on) {
        if (!light) return 0xFFFFFFFF;
        if (on) return 0xFF4E9A5A;
        android.util.TypedValue tv = new android.util.TypedValue();
        int bg = 0xFFFFFFFF;
        if (getContext().getTheme().resolveAttribute(app.sakina.reader.R.attr.themePrimaryBackground, tv, true) && tv.type >= android.util.TypedValue.TYPE_FIRST_COLOR_INT && tv.type <= android.util.TypedValue.TYPE_LAST_COLOR_INT) bg = tv.data;
        return androidx.core.graphics.ColorUtils.calculateLuminance(bg) < 0.5 ? 0xFFCCCCCC : 0xFF5B635D;
    }
    private int selected;
    private float offset;

    public SlidingTabLayout(Context context) {
        this(context, null);
    }

    public SlidingTabLayout(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }

    public SlidingTabLayout(Context context, AttributeSet attrs, int defStyle) {
        super(context, attrs, defStyle);
        density = getResources().getDisplayMetrics().density;
        setHorizontalScrollBarEnabled(false);
        setFillViewport(true);
        setWillNotDraw(false);
        strip = new LinearLayout(context);
        strip.setOrientation(LinearLayout.HORIZONTAL);
        addView(strip, ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
    }

    public void setCustomTabColorizer(TabColorizer colorizer) {
        this.colorizer = colorizer;
        invalidate();
    }

    public void setSelectedIndicatorColors(int... colors) {
        final int color = colors.length > 0 ? colors[0] : DEFAULT_INDICATOR;
        setCustomTabColorizer(new TabColorizer() {
            @Override
            public int getIndicatorColor(int position) {
                return color;
            }

            @Override
            public int getDividerColor(int position) {
                return 0;
            }
        });
    }

    public void setDistributeEvenly(boolean distributeEvenly) {
        this.distributeEvenly = distributeEvenly;
    }

    public void setViewPager(ViewPager viewPager) {
        strip.removeAllViews();
        pager = viewPager;
        if (viewPager == null || viewPager.getAdapter() == null) {
            return;
        }
        viewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() {
            @Override
            public void onPageScrolled(int position, float positionOffset, int positionOffsetPixels) {
                selected = position;
                offset = positionOffset;
                invalidate();
                View tab = strip.getChildAt(position);
                if (tab != null) {
                    int target = tab.getLeft() + (int) (positionOffset * tab.getWidth()) - (getWidth() - tab.getWidth()) / 2;
                    scrollTo(Math.max(0, target), 0);
                }
            }

            @Override
            public void onPageSelected(int position) {
                selected = position;
                highlight(position);
            }

            @Override
            public void onPageScrollStateChanged(int state) {
            }
        });
        populate();
    }

    private void populate() {
        PagerAdapter adapter = pager.getAdapter();
        for (int i = 0; i < adapter.getCount(); i++) {
            final int index = i;
            TextView tab = new TextView(getContext());
            tab.setGravity(Gravity.CENTER);
            tab.setText(adapter.getPageTitle(i));
            tab.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
            tab.setAllCaps(false);
            tab.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            tab.setTextColor(0xFFFFFFFF);
            int pad = (int) (14 * density);
            tab.setPadding(pad, pad / 2, pad, pad / 2);
            tab.setOnClickListener(new OnClickListener() {
                @Override
                public void onClick(View v) {
                    pager.setCurrentItem(index);
                }
            });
            LinearLayout.LayoutParams lp = distributeEvenly
                ? new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f)
                : new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT);
            strip.addView(tab, lp);
        }
        highlight(pager.getCurrentItem());
    }

    private void highlight(int position) {
        for (int i = 0; i < strip.getChildCount(); i++) {
            View v = strip.getChildAt(i);
            v.setAlpha(i == position ? 1f : 0.85f);
            if (v instanceof TextView) ((TextView) v).setTextColor(labelColor(i == position));
        }
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        View tab = strip.getChildAt(selected);
        if (tab == null) {
            return;
        }
        int left = tab.getLeft();
        int right = tab.getRight();
        int color = colorizer != null ? colorizer.getIndicatorColor(selected) : DEFAULT_INDICATOR;
        View next = strip.getChildAt(selected + 1);
        if (offset > 0f && next != null) {
            left = (int) (offset * next.getLeft() + (1f - offset) * left);
            right = (int) (offset * next.getRight() + (1f - offset) * right);
        }
        indicatorPaint.setColor(color);
        float m = 6 * density;
        indicatorPaint.setAntiAlias(true);
        canvas.drawRoundRect(new android.graphics.RectF(left + m, m, right - m, getHeight() - m), 24 * density, 24 * density, indicatorPaint);
    }
}
