package app.sakina.reader.pages;

import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import app.sakina.reader.core.ReadingStats;
import app.sakina.reader.core.StartQuranMode;

/** Dashboard tab: today's reading time, streak, weekly bars, daily goal and quick resume. */
public class TodayFragment extends Fragment {
    private static final int GREEN = 0xFF4E9A5A;

    private float dp;
    private SharedPreferences prefs;
    private LinearLayout column;

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle state) {
        dp = getResources().getDisplayMetrics().density;
        prefs = PreferenceManager.getDefaultSharedPreferences(getActivity());
        ScrollView scroll = new ScrollView(getActivity());
        scroll.setClipToPadding(false);
        column = new LinearLayout(getActivity());
        column.setOrientation(LinearLayout.VERTICAL);
        column.setPadding(px(16), px(16), px(16), px(24));
        scroll.addView(column, new ViewGroup.LayoutParams(-1, -2));
        return scroll;
    }

    @Override
    public void onResume() {
        super.onResume();
        build();
    }

    private int px(int v) {
        return (int) (v * dp);
    }

    private LinearLayout card() {
        LinearLayout c = new LinearLayout(getActivity());
        c.setOrientation(LinearLayout.VERTICAL);
        c.setPadding(px(18), px(16), px(18), px(16));
        android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
        g.setColor(0x14808080);
        g.setCornerRadius(px(18));
        g.setStroke(px(1), 0x33808080);
        c.setBackground(g);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = px(14);
        column.addView(c, lp);
        return c;
    }

    private TextView text(ViewGroup parent, String s, int sp, boolean bold, int color) {
        TextView t = new TextView(getActivity());
        t.setText(s);
        t.setTextSize(sp);
        if (bold) t.setTypeface(Typeface.DEFAULT_BOLD);
        if (color != 0) t.setTextColor(color);
        parent.addView(t, new LinearLayout.LayoutParams(-2, -2));
        return t;
    }

    private void build() {
        column.removeAllViews();
        int goal = prefs.getInt("goal_minutes", 5);
        long todaySec = ReadingStats.secondsOn(prefs, 0);
        int minutes = (int) (todaySec / 60);

        TextView hello = text(column, "Сегодня", 28, true, 0);
        hello.setPadding(0, 0, 0, px(14));

        LinearLayout daily = card();
        text(daily, "Чтение сегодня", 13, false, 0xFF808080);
        LinearLayout row = new LinearLayout(getActivity());
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.BOTTOM);
        daily.addView(row, new LinearLayout.LayoutParams(-1, -2));
        text(row, String.valueOf(minutes), 44, true, GREEN);
        TextView unit = text(row, " мин из " + goal, 15, false, 0xFF808080);
        unit.setPadding(px(4), 0, 0, px(8));
        ProgressBar bar = new ProgressBar(getActivity(), null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(Math.max(goal, 1) * 60);
        bar.setProgress((int) Math.min(todaySec, bar.getMax()));
        bar.getProgressDrawable().setColorFilter(GREEN, android.graphics.PorterDuff.Mode.SRC_IN);
        LinearLayout.LayoutParams bp = new LinearLayout.LayoutParams(-1, px(8));
        bp.topMargin = px(10);
        daily.addView(bar, bp);
        int streak = ReadingStats.streak(prefs);
        TextView s = text(daily, "Серия: " + streak + " " + days(streak), 15, true, 0);
        s.setPadding(0, px(12), 0, 0);

        LinearLayout week = card();
        text(week, "Эта неделя", 13, false, 0xFF808080);
        WeekBars wb = new WeekBars(getActivity(), goal * 60);
        week.addView(wb, new LinearLayout.LayoutParams(-1, px(120)));

        LinearLayout resume = card();
        int last = prefs.getInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, 1);
        text(resume, "Продолжить чтение", 13, false, 0xFF808080);
        TextView t = text(resume, "Сура № " + last, 20, true, 0);
        t.setPadding(0, px(4), 0, px(10));
        Button go = new Button(getActivity());
        go.setText("Открыть");
        go.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                new StartQuranMode(getActivity(), prefs.getInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, 1), 0);
            }
        });
        resume.addView(go, new LinearLayout.LayoutParams(-2, -2));

        LinearLayout goalCard = card();
        text(goalCard, "Цель на день", 13, false, 0xFF808080);
        LinearLayout gr = new LinearLayout(getActivity());
        gr.setGravity(Gravity.CENTER_VERTICAL);
        goalCard.addView(gr, new LinearLayout.LayoutParams(-1, -2));
        Button minus = new Button(getActivity());
        minus.setText("−");
        final TextView val = new TextView(getActivity());
        val.setTextSize(22);
        val.setTypeface(Typeface.DEFAULT_BOLD);
        val.setGravity(Gravity.CENTER);
        val.setText(goal + " мин");
        Button plus = new Button(getActivity());
        plus.setText("+");
        gr.addView(minus, new LinearLayout.LayoutParams(px(56), -2));
        gr.addView(val, new LinearLayout.LayoutParams(0, -2, 1f));
        gr.addView(plus, new LinearLayout.LayoutParams(px(56), -2));
        View.OnClickListener ch = new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                int g = prefs.getInt("goal_minutes", 5) + (((Button) v).getText().toString().equals("+") ? 1 : -1);
                prefs.edit().putInt("goal_minutes", Math.max(1, Math.min(120, g))).apply();
                build();
            }
        };
        minus.setOnClickListener(ch);
        plus.setOnClickListener(ch);
    }

    private static String days(int n) {
        int m = n % 100;
        if (m >= 11 && m <= 14) return "дней";
        switch (n % 10) {
            case 1: return "день";
            case 2: case 3: case 4: return "дня";
            default: return "дней";
        }
    }

    private final class WeekBars extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final int goalSec;

        WeekBars(android.content.Context c, int goalSec) {
            super(c);
            this.goalSec = Math.max(goalSec, 60);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            String[] names = ReadingStats.weekdayLetters();
            int w = getWidth();
            int h = getHeight();
            float slot = w / 7f;
            float label = 18 * dp;
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(11 * dp);
            for (int i = 0; i < 7; i++) {
                long sec = ReadingStats.secondsOn(prefs, 6 - i);
                float frac = Math.min(1f, sec / (float) goalSec);
                float cx = slot * i + slot / 2;
                float barW = 14 * dp;
                float full = h - label - 4 * dp;
                paint.setColor(0x22808080);
                canvas.drawRoundRect(new RectF(cx - barW / 2, 4 * dp, cx + barW / 2, 4 * dp + full), barW / 2, barW / 2, paint);
                if (frac > 0) {
                    paint.setColor(i == 6 ? GREEN : 0xFF9CC9A3);
                    float fh = Math.max(barW, full * frac);
                    canvas.drawRoundRect(new RectF(cx - barW / 2, 4 * dp + full - fh, cx + barW / 2, 4 * dp + full), barW / 2, barW / 2, paint);
                }
                paint.setColor(Color.GRAY);
                canvas.drawText(names[i], cx, h - 3 * dp, paint);
            }
        }
    }
}
