package com.tilawa.reader;

import android.content.Intent;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.core.content.res.ResourcesCompat;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;
import java.util.Locale;

public class SurahsFragment extends Fragment {
    private static final int TYPE_HEADER = 0, TYPE_SURAH = 1;

    private Prefs prefs;
    private Typeface amiri;
    private final List<Surah> shown = new ArrayList<>();
    private RecyclerView.Adapter<RecyclerView.ViewHolder> adapter;
    private boolean filtering;

    @Nullable
    @Override
    public View onCreateView(@NonNull LayoutInflater inf, @Nullable ViewGroup c, @Nullable Bundle b) {
        return inf.inflate(R.layout.fragment_surahs, c, false);
    }

    @Override
    public void onViewCreated(@NonNull View v, @Nullable Bundle b) {
        prefs = new Prefs(requireContext());
        amiri = ResourcesCompat.getFont(requireContext(), R.font.amiri);
        final QuranRepo repo = QuranRepo.get(requireContext());
        shown.addAll(repo.surahs());

        adapter = new RecyclerView.Adapter<RecyclerView.ViewHolder>() {
            @Override
            public int getItemViewType(int position) {
                return (!filtering && position == 0) ? TYPE_HEADER : TYPE_SURAH;
            }

            @NonNull
            @Override
            public RecyclerView.ViewHolder onCreateViewHolder(@NonNull ViewGroup p, int type) {
                LayoutInflater li = LayoutInflater.from(p.getContext());
                View iv = li.inflate(type == TYPE_HEADER ? R.layout.item_header : R.layout.item_surah, p, false);
                return new RecyclerView.ViewHolder(iv) {};
            }

            @Override
            public void onBindViewHolder(@NonNull RecyclerView.ViewHolder h, int position) {
                if (getItemViewType(position) == TYPE_HEADER) bindHeader(h.itemView);
                else bindSurah(h.itemView, shown.get(filtering ? position : position - 1));
            }

            @Override
            public int getItemCount() {
                return shown.size() + (filtering ? 0 : 1);
            }
        };
        RecyclerView list = v.findViewById(R.id.list);
        list.setLayoutManager(new LinearLayoutManager(requireContext()));
        list.setAdapter(adapter);

        EditText filter = v.findViewById(R.id.filter);
        filter.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int a, int c, int d) {}
            @Override public void onTextChanged(CharSequence s, int a, int c, int d) {}
            @Override
            public void afterTextChanged(Editable e) {
                String q = e.toString().trim().toLowerCase(Locale.ROOT);
                filtering = !q.isEmpty();
                shown.clear();
                for (Surah s : repo.surahs()) {
                    if (q.isEmpty() || String.valueOf(s.id).equals(q)
                            || s.translit.toLowerCase(Locale.ROOT).contains(q)
                            || s.en.toLowerCase(Locale.ROOT).contains(q)
                            || s.ru.toLowerCase(Locale.ROOT).contains(q)
                            || s.arabic.contains(q)) shown.add(s);
                }
                adapter.notifyDataSetChanged();
            }
        });
    }

    @Override
    public void onResume() {
        super.onResume();
        if (adapter != null) adapter.notifyDataSetChanged();
    }

    private void bindSurah(View v, Surah s) {
        ((TextView) v.findViewById(R.id.number)).setText(String.valueOf(s.id));
        ((TextView) v.findViewById(R.id.title)).setText(s.translit);
        ((TextView) v.findViewById(R.id.subtitle)).setText(getString(R.string.surah_meta,
                s.meaning(prefs.lang()), getString(s.meccan ? R.string.meccan : R.string.medinan), s.verses));
        TextView ar = v.findViewById(R.id.arabic_name);
        ar.setTypeface(amiri);
        ar.setText(s.arabic);
        v.setOnClickListener(x -> open(s.id, 1));
    }

    private void bindHeader(View v) {
        QuranRepo repo = QuranRepo.get(requireContext());
        int maxRead = prefs.maxRead();
        View progressCard = v.findViewById(R.id.card_progress);
        progressCard.setVisibility(maxRead > 0 ? View.VISIBLE : View.GONE);
        if (maxRead > 0) {
            float pct = 100f * maxRead / QuranRepo.TOTAL_VERSES;
            ((TextView) v.findViewById(R.id.progress_text)).setText(
                    getString(R.string.progress_text, String.format(Locale.getDefault(), "%.1f", pct)));
            ((android.widget.ProgressBar) v.findViewById(R.id.progress_bar)).setProgress(Math.round(pct * 10));
            int streak = prefs.streak();
            ((TextView) v.findViewById(R.id.streak_text)).setText(
                    streak > 0 ? getString(R.string.streak_text, streak) : getString(R.string.streak_none));
        }
        View cont = v.findViewById(R.id.card_continue);
        int ls = prefs.lastSurah();
        if (ls > 0) {
            cont.setVisibility(View.VISIBLE);
            Surah s = repo.surah(ls);
            ((TextView) v.findViewById(R.id.continue_text)).setText(
                    getString(R.string.continue_at, s.translit, prefs.lastAyah()));
            cont.setOnClickListener(x -> open(ls, prefs.lastAyah()));
        } else {
            cont.setVisibility(View.GONE);
        }

        // "Verse of the day": a fixed verse per calendar day.
        Calendar cal = Calendar.getInstance();
        int seed = cal.get(Calendar.YEAR) * 400 + cal.get(Calendar.DAY_OF_YEAR);
        int target = Math.floorMod(seed * 7919, 6236);
        int sId = 1;
        for (Surah s : repo.surahs()) {
            if (target < s.verses) { sId = s.id; break; }
            target -= s.verses;
        }
        final Verse daily = repo.verse(sId, target + 1);
        TextView ar = v.findViewById(R.id.daily_arabic);
        ar.setTypeface(amiri);
        ar.setText(daily.arabic);
        ((TextView) v.findViewById(R.id.daily_translation)).setText(daily.translation(prefs.lang()));
        ((TextView) v.findViewById(R.id.daily_ref)).setText(
                getString(R.string.daily_ref, repo.surah(sId).translit, daily.number));
        v.findViewById(R.id.card_daily).setOnClickListener(x -> open(daily.surah, daily.number));
    }

    private void open(int surah, int ayah) {
        startActivity(new Intent(requireContext(), ReaderActivity.class)
                .putExtra(ReaderActivity.EXTRA_SURAH, surah).putExtra(ReaderActivity.EXTRA_AYAH, ayah));
    }
}
