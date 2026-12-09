package com.tilawa.reader;

import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

public class JuzFragment extends Fragment {
    /** First verse (surah, ayah) of each of the 30 juz. */
    public static final int[][] STARTS = {
            {1, 1}, {2, 142}, {2, 253}, {3, 93}, {4, 24}, {4, 148}, {5, 82}, {6, 111}, {7, 88}, {8, 41},
            {9, 93}, {11, 6}, {12, 53}, {15, 1}, {17, 1}, {18, 75}, {21, 1}, {23, 1}, {25, 21}, {27, 56},
            {29, 46}, {33, 31}, {36, 28}, {39, 32}, {41, 47}, {46, 1}, {51, 31}, {58, 1}, {67, 1}, {78, 1}};

    @Nullable
    @Override
    public View onCreateView(@NonNull LayoutInflater inf, @Nullable ViewGroup c, @Nullable Bundle b) {
        RecyclerView list = new RecyclerView(requireContext());
        list.setLayoutManager(new LinearLayoutManager(requireContext()));
        final QuranRepo repo = QuranRepo.get(requireContext());
        list.setAdapter(new RecyclerView.Adapter<RecyclerView.ViewHolder>() {
            @NonNull
            @Override
            public RecyclerView.ViewHolder onCreateViewHolder(@NonNull ViewGroup p, int t) {
                View v = LayoutInflater.from(p.getContext()).inflate(R.layout.item_surah, p, false);
                return new RecyclerView.ViewHolder(v) {};
            }

            @Override
            public void onBindViewHolder(@NonNull RecyclerView.ViewHolder h, int i) {
                int s = STARTS[i][0], a = STARTS[i][1];
                View v = h.itemView;
                ((TextView) v.findViewById(R.id.number)).setText(String.valueOf(i + 1));
                ((TextView) v.findViewById(R.id.title)).setText(getString(R.string.juz_n, i + 1));
                ((TextView) v.findViewById(R.id.subtitle)).setText(
                        getString(R.string.juz_starts, repo.surah(s).translit, a));
                ((TextView) v.findViewById(R.id.arabic_name)).setText("");
                v.setOnClickListener(x -> startActivity(new Intent(requireContext(), ReaderActivity.class)
                        .putExtra(ReaderActivity.EXTRA_SURAH, s).putExtra(ReaderActivity.EXTRA_AYAH, a)));
            }

            @Override
            public int getItemCount() {
                return STARTS.length;
            }
        });
        return list;
    }
}
