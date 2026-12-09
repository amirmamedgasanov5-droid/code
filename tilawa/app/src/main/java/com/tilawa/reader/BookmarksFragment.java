package com.tilawa.reader;

import android.content.Intent;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.core.content.res.ResourcesCompat;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class BookmarksFragment extends Fragment implements VerseAdapter.Listener {
    private final List<Verse> items = new ArrayList<>();
    private VerseAdapter adapter;
    private Prefs prefs;
    private View empty;

    @Nullable
    @Override
    public View onCreateView(@NonNull LayoutInflater inf, @Nullable ViewGroup c, @Nullable Bundle b) {
        return inf.inflate(R.layout.fragment_bookmarks, c, false);
    }

    @Override
    public void onViewCreated(@NonNull View v, @Nullable Bundle b) {
        prefs = new Prefs(requireContext());
        Typeface amiri = ResourcesCompat.getFont(requireContext(), R.font.amiri);
        adapter = new VerseAdapter(items, prefs, amiri, true, this);
        RecyclerView list = v.findViewById(R.id.list);
        list.setLayoutManager(new LinearLayoutManager(requireContext()));
        list.setAdapter(adapter);
        empty = v.findViewById(R.id.empty);
    }

    @Override
    public void onResume() {
        super.onResume();
        reload();
    }

    private void reload() {
        QuranRepo repo = QuranRepo.get(requireContext());
        items.clear();
        for (String k : prefs.bookmarks()) {
            String[] p = k.split(":");
            try {
                items.add(repo.verse(Integer.parseInt(p[0]), Integer.parseInt(p[1])));
            } catch (RuntimeException ignored) {
                // skip malformed keys
            }
        }
        Collections.sort(items, (a, b) -> a.surah != b.surah ? a.surah - b.surah : a.number - b.number);
        adapter.notifyDataSetChanged();
        empty.setVisibility(items.isEmpty() ? View.VISIBLE : View.GONE);
    }

    @Override public void onPlay(int p) {}

    @Override
    public void onBookmark(int p) {
        if (p < 0) return;
        VerseActions.toggleBookmark(requireContext(), items.get(p), prefs);
        reload();
    }

    @Override
    public void onCopy(int p) {
        if (p >= 0) VerseActions.copy(requireContext(), items.get(p), prefs);
    }

    @Override
    public void onShare(int p) {
        if (p >= 0) VerseActions.share(requireContext(), items.get(p), prefs);
    }

    @Override
    public void onClick(int p) {
        if (p < 0) return;
        Verse v = items.get(p);
        startActivity(new Intent(requireContext(), ReaderActivity.class)
                .putExtra(ReaderActivity.EXTRA_SURAH, v.surah).putExtra(ReaderActivity.EXTRA_AYAH, v.number));
    }
}
