package com.tilawa.reader;

import android.graphics.Typeface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.recyclerview.widget.RecyclerView;

import java.util.List;

/** Verse list used by the reader and (with {@code compact}) by bookmarks and search. */
public class VerseAdapter extends RecyclerView.Adapter<VerseAdapter.Holder> {
    public interface Listener {
        void onPlay(int position);
        void onBookmark(int position);
        void onCopy(int position);
        void onShare(int position);
        void onClick(int position);
    }

    private final List<Verse> items;
    private final Prefs prefs;
    private final Listener listener;
    private final boolean compact;
    private final Typeface amiri;
    private int playing = -1;

    public VerseAdapter(List<Verse> items, Prefs prefs, Typeface amiri, boolean compact, Listener listener) {
        this.items = items;
        this.prefs = prefs;
        this.amiri = amiri;
        this.compact = compact;
        this.listener = listener;
    }

    public void setPlaying(int position) {
        int old = playing;
        playing = position;
        if (old >= 0) notifyItemChanged(old);
        if (position >= 0) notifyItemChanged(position);
    }

    @NonNull
    @Override
    public Holder onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        View v = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_verse, parent, false);
        return new Holder(v);
    }

    @Override
    public void onBindViewHolder(@NonNull Holder h, int position) {
        Verse v = items.get(position);
        String lang = prefs.lang();
        h.ref.setText(compact
                ? h.itemView.getContext().getString(R.string.verse_ref, v.surah, v.number)
                : String.valueOf(v.number));
        h.arabic.setTypeface(amiri);
        h.arabic.setTextSize(prefs.arabicSize());
        h.arabic.setText(v.arabic);
        boolean tl = prefs.showTranslit();
        h.translit.setVisibility(tl ? View.VISIBLE : View.GONE);
        h.translit.setText(v.translit);
        boolean tr = prefs.showTranslation();
        h.translation.setVisibility(tr ? View.VISIBLE : View.GONE);
        h.translation.setText(v.translation(lang));
        h.bookmark.setImageResource(prefs.isBookmarked(v.key()) ? R.drawable.ic_bookmark : R.drawable.ic_bookmark_border);
        h.play.setVisibility(compact ? View.GONE : View.VISIBLE);
        h.play.setImageResource(position == playing ? R.drawable.ic_pause : R.drawable.ic_play);
        h.itemView.setActivated(position == playing);
        h.play.setOnClickListener(x -> listener.onPlay(h.getBindingAdapterPosition()));
        h.bookmark.setOnClickListener(x -> listener.onBookmark(h.getBindingAdapterPosition()));
        h.copy.setOnClickListener(x -> listener.onCopy(h.getBindingAdapterPosition()));
        h.share.setOnClickListener(x -> listener.onShare(h.getBindingAdapterPosition()));
        h.itemView.setOnClickListener(compact ? x -> listener.onClick(h.getBindingAdapterPosition()) : null);
        h.itemView.setClickable(compact);
    }

    @Override
    public int getItemCount() {
        return items.size();
    }

    static class Holder extends RecyclerView.ViewHolder {
        final TextView ref, arabic, translit, translation;
        final ImageButton play, bookmark, copy, share;

        Holder(View v) {
            super(v);
            ref = v.findViewById(R.id.ref);
            arabic = v.findViewById(R.id.arabic);
            translit = v.findViewById(R.id.translit);
            translation = v.findViewById(R.id.translation);
            play = v.findViewById(R.id.play);
            bookmark = v.findViewById(R.id.bookmark);
            copy = v.findViewById(R.id.copy);
            share = v.findViewById(R.id.share);
        }
    }
}
