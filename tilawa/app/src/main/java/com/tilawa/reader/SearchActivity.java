package com.tilawa.reader;

import android.content.Intent;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.ProgressBar;
import android.widget.TextView;

import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.res.ResourcesCompat;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

import com.google.android.material.appbar.MaterialToolbar;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public class SearchActivity extends AppCompatActivity implements VerseAdapter.Listener {
    private final List<Verse> results = new ArrayList<>();
    private final ExecutorService exec = Executors.newSingleThreadExecutor();
    private VerseAdapter adapter;
    private Prefs prefs;
    private ProgressBar progress;
    private TextView empty;
    private int token;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        setContentView(R.layout.activity_search);
        prefs = new Prefs(this);
        MaterialToolbar tb = findViewById(R.id.toolbar);
        setSupportActionBar(tb);
        tb.setNavigationOnClickListener(v -> finish());

        Typeface amiri = ResourcesCompat.getFont(this, R.font.amiri);
        adapter = new VerseAdapter(results, prefs, amiri, true, this);
        RecyclerView list = findViewById(R.id.list);
        list.setLayoutManager(new LinearLayoutManager(this));
        list.setAdapter(adapter);
        progress = findViewById(R.id.progress);
        empty = findViewById(R.id.empty);

        EditText input = findViewById(R.id.query);
        input.requestFocus();
        input.setOnEditorActionListener((v, id, e) -> {
            if (id == EditorInfo.IME_ACTION_SEARCH) {
                run(input.getText().toString());
                return true;
            }
            return false;
        });
        input.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int a, int c, int d) {}
            @Override public void onTextChanged(CharSequence s, int a, int c, int d) {}
            @Override public void afterTextChanged(Editable e) {
                run(e.toString());
            }
        });
    }

    private void run(String q) {
        final int my = ++token;
        if (q.trim().length() < 2) {
            results.clear();
            adapter.notifyDataSetChanged();
            empty.setText(R.string.search_hint_long);
            empty.setVisibility(View.VISIBLE);
            progress.setVisibility(View.GONE);
            return;
        }
        progress.setVisibility(View.VISIBLE);
        final String lang = prefs.lang();
        exec.execute(() -> {
            List<Verse> found = QuranRepo.get(this).search(q, lang, 200);
            runOnUiThread(() -> {
                if (my != token) return;
                results.clear();
                results.addAll(found);
                adapter.notifyDataSetChanged();
                progress.setVisibility(View.GONE);
                empty.setText(R.string.no_results);
                empty.setVisibility(found.isEmpty() ? View.VISIBLE : View.GONE);
            });
        });
    }

    @Override
    protected void onDestroy() {
        exec.shutdownNow();
        super.onDestroy();
    }

    @Override public void onPlay(int p) {}

    @Override
    public void onBookmark(int p) {
        if (p < 0) return;
        VerseActions.toggleBookmark(this, results.get(p), prefs);
        adapter.notifyItemChanged(p);
    }

    @Override
    public void onCopy(int p) {
        if (p >= 0) VerseActions.copy(this, results.get(p), prefs);
    }

    @Override
    public void onShare(int p) {
        if (p >= 0) VerseActions.share(this, results.get(p), prefs);
    }

    @Override
    public void onClick(int p) {
        if (p < 0) return;
        Verse v = results.get(p);
        startActivity(new Intent(this, ReaderActivity.class)
                .putExtra(ReaderActivity.EXTRA_SURAH, v.surah).putExtra(ReaderActivity.EXTRA_AYAH, v.number));
    }
}
