package com.tilawa.reader;

import android.graphics.Typeface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.core.content.res.ResourcesCompat;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

import org.json.JSONArray;
import org.json.JSONException;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;

public class NamesFragment extends Fragment {
    private JSONArray names;

    @Nullable
    @Override
    public View onCreateView(@NonNull LayoutInflater inf, @Nullable ViewGroup c, @Nullable Bundle b) {
        try (InputStream in = requireContext().getAssets().open("names.json")) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            names = new JSONArray(out.toString("UTF-8"));
        } catch (IOException | JSONException e) {
            names = new JSONArray();
        }
        final String lang = new Prefs(requireContext()).lang();
        final Typeface amiri = ResourcesCompat.getFont(requireContext(), R.font.amiri);
        RecyclerView list = new RecyclerView(requireContext());
        list.setLayoutManager(new LinearLayoutManager(requireContext()));
        list.setAdapter(new RecyclerView.Adapter<RecyclerView.ViewHolder>() {
            @NonNull
            @Override
            public RecyclerView.ViewHolder onCreateViewHolder(@NonNull ViewGroup p, int t) {
                View v = LayoutInflater.from(p.getContext()).inflate(R.layout.item_surah, p, false);
                return new RecyclerView.ViewHolder(v) {};
            }

            @Override
            public void onBindViewHolder(@NonNull RecyclerView.ViewHolder h, int i) {
                View v = h.itemView;
                try {
                    org.json.JSONObject o = names.getJSONObject(i);
                    ((TextView) v.findViewById(R.id.number)).setText(String.valueOf(i + 1));
                    ((TextView) v.findViewById(R.id.title)).setText(o.getString("tr"));
                    ((TextView) v.findViewById(R.id.subtitle)).setText(o.getString("ru".equals(lang) ? "ru" : "en"));
                    TextView ar = v.findViewById(R.id.arabic_name);
                    ar.setTypeface(amiri);
                    ar.setText(o.getString("ar"));
                } catch (JSONException ignored) {
                    // entry skipped
                }
                v.setClickable(false);
                v.setBackground(null);
            }

            @Override
            public int getItemCount() {
                return names.length();
            }
        });
        return list;
    }
}
