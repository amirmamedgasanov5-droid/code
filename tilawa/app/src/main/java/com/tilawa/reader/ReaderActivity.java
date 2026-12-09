package com.tilawa.reader;

import android.graphics.Typeface;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.media.PlaybackParams;
import android.os.Handler;
import android.os.Looper;
import android.view.Menu;
import android.view.MenuItem;
import android.widget.ScrollView;
import java.io.File;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageButton;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.res.ResourcesCompat;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

import com.google.android.material.appbar.MaterialToolbar;

import java.io.IOException;
import java.util.List;
import java.util.Locale;

public class ReaderActivity extends AppCompatActivity implements VerseAdapter.Listener {
    public static final String EXTRA_SURAH = "surah";
    public static final String EXTRA_AYAH = "ayah";

    private Prefs prefs;
    private Surah surah;
    private List<Verse> verses;
    private VerseAdapter adapter;
    private LinearLayoutManager layout;
    private RecyclerView list;
    private MediaPlayer player;
    private int playingIndex = -1;
    private boolean prepared;
    private int lastPlayed = -1;
    private View playerBar;
    private TextView playerTitle;
    private ImageButton playerToggle;
    private TextView speedBtn, repeatBtn, mushafText;
    private View mushafScroll;
    private int repeatLeft;
    private final Handler ui = new Handler(Looper.getMainLooper());

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        setContentView(R.layout.activity_reader);
        prefs = new Prefs(this);
        QuranRepo repo = QuranRepo.get(this);
        surah = repo.surah(getIntent().getIntExtra(EXTRA_SURAH, 1));
        verses = repo.verses(surah.id);

        MaterialToolbar tb = findViewById(R.id.toolbar);
        setSupportActionBar(tb);
        tb.setNavigationOnClickListener(v -> finish());
        tb.setTitle(surah.id + ". " + surah.translit);
        tb.setSubtitle(surah.meaning(prefs.lang()) + " · " + getString(R.string.verses_count, surah.verses));

        Typeface amiri = ResourcesCompat.getFont(this, R.font.amiri);
        adapter = new VerseAdapter(verses, prefs, amiri, false, this);
        list = findViewById(R.id.list);
        layout = new LinearLayoutManager(this);
        list.setLayoutManager(layout);
        list.setAdapter(adapter);
        list.addOnScrollListener(new RecyclerView.OnScrollListener() {
            @Override
            public void onScrollStateChanged(RecyclerView rv, int state) {
                if (state == RecyclerView.SCROLL_STATE_IDLE) saveProgress();
            }
        });

        playerBar = findViewById(R.id.player_bar);
        playerTitle = findViewById(R.id.player_title);
        playerToggle = findViewById(R.id.player_toggle);
        playerToggle.setOnClickListener(v -> togglePlayback());
        speedBtn = findViewById(R.id.player_speed);
        repeatBtn = findViewById(R.id.player_repeat);
        mushafText = findViewById(R.id.mushaf_text);
        mushafScroll = findViewById(R.id.mushaf_scroll);
        speedBtn.setOnClickListener(v -> {
            prefs.setSpeedIndex((prefs.speedIndex() + 1) % Prefs.SPEEDS.length);
            updateOptionLabels();
            applySpeed();
        });
        repeatBtn.setOnClickListener(v -> {
            prefs.setRepeatIndex((prefs.repeatIndex() + 1) % Prefs.REPEATS.length);
            updateOptionLabels();
            repeatLeft = Prefs.REPEATS[prefs.repeatIndex()] - 1;
        });
        updateOptionLabels();
        applyMode();
        findViewById(R.id.player_next).setOnClickListener(v -> playIndex(playingIndex + 1));
        findViewById(R.id.player_prev).setOnClickListener(v -> playIndex(playingIndex - 1));
        findViewById(R.id.player_stop).setOnClickListener(v -> stopPlayback());

        int ayah = getIntent().getIntExtra(EXTRA_AYAH, 1);
        if (ayah > 1) layout.scrollToPositionWithOffset(Math.min(ayah, verses.size()) - 1, 0);
        prefs.setLastRead(surah.id, Math.max(1, ayah));
    }

    @Override
    protected void onResume() {
        super.onResume();
        adapter.notifyDataSetChanged();
    }

    private void saveProgress() {
        int first = layout.findFirstVisibleItemPosition();
        if (first >= 0) prefs.setLastRead(surah.id, first + 1);
    }

    // ---- audio -------------------------------------------------------------------------------

    private String url(Verse v) {
        return String.format(Locale.US, "https://everyayah.com/data/%s/%03d%03d.mp3",
                Prefs.RECITER_IDS[prefs.reciter()], v.surah, v.number);
    }

    private void playIndex(int index) {
        if (index < 0 || index >= verses.size()) {
            stopPlayback();
            return;
        }
        releasePlayer();
        playingIndex = index;
        prepared = false;
        adapter.setPlaying(index);
        list.smoothScrollToPosition(index);
        playerBar.setVisibility(View.VISIBLE);
        if (index != lastPlayed) repeatLeft = Prefs.REPEATS[prefs.repeatIndex()] - 1;
        lastPlayed = index;
        playerTitle.setText(getString(R.string.now_playing, surah.translit, index + 1));
        playerToggle.setImageResource(R.drawable.ic_pause);
        player = new MediaPlayer();
        player.setAudioAttributes(new AudioAttributes.Builder()
                .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).setUsage(AudioAttributes.USAGE_MEDIA).build());
        try {
            Verse v = verses.get(index);
            String reciter = Prefs.RECITER_IDS[prefs.reciter()];
            File cached = AudioCache.file(this, reciter, v.surah, v.number);
            if (AudioCache.has(this, reciter, v.surah, v.number)) player.setDataSource(cached.getAbsolutePath());
            else player.setDataSource(url(v));
        } catch (IOException e) {
            onAudioError();
            return;
        }
        player.setOnPreparedListener(mp -> {
            prepared = true;
            applySpeed();
            mp.start();
        });
        player.setOnCompletionListener(mp -> {
            if (repeatLeft > 0) {
                repeatLeft--;
                mp.seekTo(0);
                mp.start();
            } else {
                playIndex(playingIndex + 1);
            }
        });
        player.setOnErrorListener((mp, what, extra) -> {
            onAudioError();
            return true;
        });
        player.prepareAsync();
    }

    private void applySpeed() {
        if (player == null || !prepared) return;
        try {
            boolean was = player.isPlaying();
            player.setPlaybackParams(new PlaybackParams().setSpeed(Prefs.SPEEDS[prefs.speedIndex()]));
            if (!was) player.pause();
        } catch (IllegalStateException | IllegalArgumentException ignored) {
            // speed change not supported on this device
        }
    }

    private void updateOptionLabels() {
        float sp = Prefs.SPEEDS[prefs.speedIndex()];
        speedBtn.setText(String.format(Locale.US, "%s×", sp == (int) sp ? String.valueOf((int) sp) : String.valueOf(sp)));
        repeatBtn.setText(getString(R.string.repeat_label, Prefs.REPEATS[prefs.repeatIndex()]));
    }

    // ---- reading mode / menu -----------------------------------------------------------------

    private static String arabicDigits(int n) {
        StringBuilder b = new StringBuilder();
        for (char c : String.valueOf(n).toCharArray()) b.append((char) ('\u0660' + (c - '0')));
        return b.toString();
    }

    private void applyMode() {
        boolean mushaf = prefs.mushaf();
        list.setVisibility(mushaf ? View.GONE : View.VISIBLE);
        mushafScroll.setVisibility(mushaf ? View.VISIBLE : View.GONE);
        if (mushaf) {
            stopPlayback();
            StringBuilder b = new StringBuilder();
            if (surah.id != 1 && surah.id != 9) b.append("بِسۡمِ ٱللَّهِ ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ\n");
            for (Verse v : verses) b.append(v.arabic).append(" \uFD3F").append(arabicDigits(v.number)).append("\uFD3E ");
            mushafText.setTypeface(ResourcesCompat.getFont(this, R.font.amiri));
            mushafText.setTextSize(prefs.arabicSize() + 2);
            mushafText.setText(b.toString().trim());
        }
        invalidateOptionsMenu();
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.reader_menu, menu);
        menu.findItem(R.id.action_mushaf).setChecked(prefs.mushaf());
        menu.findItem(R.id.action_download).setVisible(!prefs.mushaf());
        return true;
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem item) {
        if (item.getItemId() == R.id.action_mushaf) {
            prefs.setMushaf(!prefs.mushaf());
            applyMode();
            return true;
        }
        if (item.getItemId() == R.id.action_download) {
            downloadSurah();
            return true;
        }
        return super.onOptionsItemSelected(item);
    }

    private void downloadSurah() {
        final String reciter = Prefs.RECITER_IDS[prefs.reciter()];
        int have = AudioCache.cachedCount(this, reciter, surah.id, surah.verses);
        if (have == surah.verses) {
            Toast.makeText(this, R.string.already_downloaded, Toast.LENGTH_SHORT).show();
            return;
        }
        Toast.makeText(this, R.string.download_started, Toast.LENGTH_SHORT).show();
        AudioCache.downloadSurah(getApplicationContext(), reciter, surah.id, surah.verses, ui, new AudioCache.Progress() {
            @Override
            public void onProgress(int done, int total) {
                if (!isFinishing()) tbSubtitle(getString(R.string.downloading, done, total));
            }

            @Override
            public void onFinished(boolean ok) {
                if (isFinishing()) return;
                tbSubtitle(surah.meaning(prefs.lang()) + " · " + getString(R.string.verses_count, surah.verses));
                Toast.makeText(ReaderActivity.this, ok ? R.string.download_done : R.string.download_failed, Toast.LENGTH_LONG).show();
            }
        });
    }

    private void tbSubtitle(String s) {
        MaterialToolbar tb = findViewById(R.id.toolbar);
        tb.setSubtitle(s);
    }

    private void onAudioError() {
        Toast.makeText(this, R.string.audio_error, Toast.LENGTH_LONG).show();
        stopPlayback();
    }

    private void togglePlayback() {
        if (player == null) return;
        if (!prepared) return;
        if (player.isPlaying()) {
            player.pause();
            playerToggle.setImageResource(R.drawable.ic_play);
        } else {
            player.start();
            playerToggle.setImageResource(R.drawable.ic_pause);
        }
    }

    private void stopPlayback() {
        releasePlayer();
        playingIndex = -1;
        lastPlayed = -1;
        adapter.setPlaying(-1);
        playerBar.setVisibility(View.GONE);
    }

    private void releasePlayer() {
        if (player != null) {
            player.release();
            player = null;
        }
        prepared = false;
    }

    @Override
    protected void onStop() {
        super.onStop();
        saveProgress();
        if (player != null && prepared && player.isPlaying()) {
            player.pause();
            playerToggle.setImageResource(R.drawable.ic_play);
        }
    }

    @Override
    protected void onDestroy() {
        releasePlayer();
        super.onDestroy();
    }

    // ---- verse actions -----------------------------------------------------------------------

    @Override
    public void onPlay(int position) {
        if (position < 0) return;
        if (position == playingIndex) togglePlayback();
        else playIndex(position);
    }

    @Override
    public void onBookmark(int position) {
        if (position < 0) return;
        VerseActions.toggleBookmark(this, verses.get(position), prefs);
        adapter.notifyItemChanged(position);
    }

    @Override
    public void onCopy(int position) {
        if (position >= 0) VerseActions.copy(this, verses.get(position), prefs);
    }

    @Override
    public void onShare(int position) {
        if (position >= 0) VerseActions.share(this, verses.get(position), prefs);
    }

    @Override
    public void onClick(int position) {}
}
