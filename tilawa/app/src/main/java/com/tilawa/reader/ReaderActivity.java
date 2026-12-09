package com.tilawa.reader;

import android.graphics.Typeface;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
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
    private View playerBar;
    private TextView playerTitle;
    private ImageButton playerToggle;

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
        playerTitle.setText(getString(R.string.now_playing, surah.translit, index + 1));
        playerToggle.setImageResource(R.drawable.ic_pause);
        player = new MediaPlayer();
        player.setAudioAttributes(new AudioAttributes.Builder()
                .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).setUsage(AudioAttributes.USAGE_MEDIA).build());
        try {
            player.setDataSource(url(verses.get(index)));
        } catch (IOException e) {
            onAudioError();
            return;
        }
        player.setOnPreparedListener(mp -> {
            prepared = true;
            mp.start();
        });
        player.setOnCompletionListener(mp -> playIndex(playingIndex + 1));
        player.setOnErrorListener((mp, what, extra) -> {
            onAudioError();
            return true;
        });
        player.prepareAsync();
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
