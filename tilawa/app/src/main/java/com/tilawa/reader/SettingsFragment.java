package com.tilawa.reader;

import android.graphics.Typeface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.RadioGroup;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.AdapterView;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.core.content.res.ResourcesCompat;
import androidx.fragment.app.Fragment;

import com.google.android.material.materialswitch.MaterialSwitch;

public class SettingsFragment extends Fragment {
    @Nullable
    @Override
    public View onCreateView(@NonNull LayoutInflater inf, @Nullable ViewGroup c, @Nullable Bundle b) {
        return inf.inflate(R.layout.fragment_settings, c, false);
    }

    @Override
    public void onViewCreated(@NonNull View v, @Nullable Bundle b) {
        final Prefs p = new Prefs(requireContext());

        RadioGroup theme = v.findViewById(R.id.theme_group);
        theme.check(p.theme() == 1 ? R.id.theme_light : p.theme() == 2 ? R.id.theme_dark : R.id.theme_system);
        theme.setOnCheckedChangeListener((g, id) -> {
            p.setTheme(id == R.id.theme_light ? 1 : id == R.id.theme_dark ? 2 : 0);
            p.applyTheme();
        });

        RadioGroup lang = v.findViewById(R.id.lang_group);
        lang.check("ru".equals(p.lang()) ? R.id.lang_ru : R.id.lang_en);
        lang.setOnCheckedChangeListener((g, id) -> p.setLang(id == R.id.lang_ru ? "ru" : "en"));

        MaterialSwitch tr = v.findViewById(R.id.sw_translation);
        tr.setChecked(p.showTranslation());
        tr.setOnCheckedChangeListener((x, on) -> p.setShowTranslation(on));
        MaterialSwitch tl = v.findViewById(R.id.sw_translit);
        tl.setChecked(p.showTranslit());
        tl.setOnCheckedChangeListener((x, on) -> p.setShowTranslit(on));

        final TextView preview = v.findViewById(R.id.size_preview);
        Typeface amiri = ResourcesCompat.getFont(requireContext(), R.font.amiri);
        preview.setTypeface(amiri);
        preview.setTextSize(p.arabicSize());
        SeekBar size = v.findViewById(R.id.size_seek);
        size.setMax(32);                      // 20..52 sp
        size.setProgress(p.arabicSize() - 20);
        size.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar s, int value, boolean user) {
                p.setArabicSize(20 + value);
                preview.setTextSize(20 + value);
            }
            @Override public void onStartTrackingTouch(SeekBar s) {}
            @Override public void onStopTrackingTouch(SeekBar s) {}
        });

        Spinner rec = v.findViewById(R.id.reciter_spinner);
        rec.setAdapter(new ArrayAdapter<>(requireContext(), android.R.layout.simple_spinner_dropdown_item,
                getResources().getStringArray(R.array.reciters)));
        rec.setSelection(p.reciter());
        rec.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onItemSelected(AdapterView<?> a, View view, int pos, long id) {
                p.setReciter(pos);
            }
            @Override public void onNothingSelected(AdapterView<?> a) {}
        });
    }
}
