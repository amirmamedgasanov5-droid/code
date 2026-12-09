package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.SeekBar;
import androidx.appcompat.app.AppCompatDialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_Visual;
import ing.galgaev.quran.common.StartQuranMode;

/* loaded from: classes.dex */
public class DialogSoundVolume extends AppCompatDialogFragment implements View.OnClickListener {
    public static final String QURAN_ON_AUDIO = "Audio_Quran";
    public static final String QURAN_VOLUME = "volume_Quran";
    public static final String TAFSIR_ON_AUDIO = "Audio_Tafsir";
    public static final String TAFSIR_VOLUME = "volume_Tafsir";
    public static final String TRANSLATE_ON_AUDIO = "Audio_Translate";
    public static final String TRANSLATE_VOLUME = "volume_Perevod";
    public static final String VOLUME_SAW_IN = "volume_OnOff_SAWin";
    public static final String VOLUME_SOFT_IN = "volume_OnOff_SoftIn";
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    CheckBox cbQuaran;
    CheckBox cbTafsir;
    CheckBox cbTranslate;
    float fPerevod;
    float fQuran;
    float fTrans;
    String prishol_Ot;
    SharedPreferences sPref;
    SeekBar sbQuran;
    SeekBar sbTafsir;
    SeekBar sbTranslate;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Микшер");
        View inflate = layoutInflater.inflate(R.layout.dialog_sound_volume, viewGroup, false);
        this.prishol_Ot = getArguments().getString(StartQuranMode.WHAT_QURAN_KEY);
        this.sPref = getActivity().getSharedPreferences(this.prishol_Ot, 0);
        this.sbQuran = (SeekBar) inflate.findViewById(R.id.sbQuran);
        this.sbQuran.setEnabled(this.sPref.getBoolean(QURAN_ON_AUDIO, true));
        this.sbTranslate = (SeekBar) inflate.findViewById(R.id.sbTranslate);
        this.sbTranslate.setEnabled(this.sPref.getBoolean(TRANSLATE_ON_AUDIO, true));
        this.sbTafsir = (SeekBar) inflate.findViewById(R.id.sbTafsir);
        this.sbTafsir.setEnabled(this.sPref.getBoolean(TAFSIR_ON_AUDIO, true));
        this.cbQuaran = (CheckBox) inflate.findViewById(R.id.cbAudioQuran);
        this.cbQuaran.setChecked(this.sPref.getBoolean(QURAN_ON_AUDIO, true));
        this.cbTranslate = (CheckBox) inflate.findViewById(R.id.cbAudioTranslate);
        this.cbTranslate.setChecked(this.sPref.getBoolean(TRANSLATE_ON_AUDIO, true));
        this.cbTafsir = (CheckBox) inflate.findViewById(R.id.cbAudioTafsir);
        this.cbTafsir.setChecked(this.sPref.getBoolean(TAFSIR_ON_AUDIO, true));
        if (this.prishol_Ot.equals(PlayQuran_Visual.QURAN_VISUAL_PLAYER_PREF)) {
            this.cbTafsir.setEnabled(false);
        }
        this.cbQuaran.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundVolume.1
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                SharedPreferences.Editor edit = DialogSoundVolume.this.sPref.edit();
                if (!z && !DialogSoundVolume.this.cbTranslate.isChecked()) {
                    DialogSoundVolume.this.cbTranslate.setChecked(true);
                }
                DialogSoundVolume.this.sbQuran.setEnabled(z);
                edit.putBoolean(DialogSoundVolume.QURAN_ON_AUDIO, z);
                edit.commit();
            }
        });
        this.cbTranslate.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundVolume.2
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                SharedPreferences.Editor edit = DialogSoundVolume.this.sPref.edit();
                if (!z && !DialogSoundVolume.this.cbQuaran.isChecked()) {
                    DialogSoundVolume.this.cbQuaran.setChecked(true);
                }
                DialogSoundVolume.this.sbTranslate.setEnabled(z);
                edit.putBoolean(DialogSoundVolume.TRANSLATE_ON_AUDIO, z);
                edit.commit();
            }
        });
        this.cbTafsir.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundVolume.3
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                SharedPreferences.Editor edit = DialogSoundVolume.this.sPref.edit();
                DialogSoundVolume.this.sbTafsir.setEnabled(z);
                edit.putBoolean(DialogSoundVolume.TAFSIR_ON_AUDIO, z);
                edit.commit();
            }
        });
        ((Button) inflate.findViewById(R.id.btnUpdate)).setOnClickListener(this);
        this.fQuran = this.sPref.getFloat(QURAN_VOLUME, 1.0f);
        this.fTrans = this.sPref.getFloat(TAFSIR_VOLUME, 0.6f);
        this.fPerevod = this.sPref.getFloat(TRANSLATE_VOLUME, 1.0f);
        this.sbQuran.setProgress((int) ((this.fQuran * 100.0f) - 30.0f));
        this.sbTranslate.setProgress((int) ((this.fPerevod * 100.0f) - 10.0f));
        this.sbTafsir.setProgress((int) ((this.fTrans * 100.0f) - 10.0f));
        this.sbQuran.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundVolume.4
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i + 30;
                StringBuilder sb = new StringBuilder();
                sb.append(" VOLUME Quran ");
                sb.append(i2 / 100);
                sb.append(" size ");
                sb.append(i2);
                Log.d(DB_GBookmarks.LOG_TAG, sb.toString());
                DialogSoundVolume.this.fQuran = i2 / 100.0f;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundVolume.this.sPref.edit();
                edit.putFloat(DialogSoundVolume.QURAN_VOLUME, DialogSoundVolume.this.fQuran);
                edit.commit();
            }
        });
        this.sbTranslate.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundVolume.5
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i + 10;
                StringBuilder sb = new StringBuilder();
                sb.append(" VOLUME Translate ");
                sb.append(i2 / 100);
                sb.append(" size ");
                sb.append(i2);
                Log.d(DB_GBookmarks.LOG_TAG, sb.toString());
                DialogSoundVolume.this.fPerevod = i2 / 100.0f;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundVolume.this.sPref.edit();
                edit.putFloat(DialogSoundVolume.TRANSLATE_VOLUME, DialogSoundVolume.this.fPerevod);
                edit.commit();
            }
        });
        this.sbTafsir.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundVolume.6
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i + 10;
                StringBuilder sb = new StringBuilder();
                sb.append(" VOLUME Tafsir ");
                float f = i2 / 100.0f;
                sb.append(f);
                sb.append(" size ");
                sb.append(i2);
                Log.d(DB_GBookmarks.LOG_TAG, sb.toString());
                DialogSoundVolume.this.fTrans = f;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundVolume.this.sPref.edit();
                edit.putFloat(DialogSoundVolume.TAFSIR_VOLUME, DialogSoundVolume.this.fTrans);
                edit.commit();
            }
        });
        return inflate;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        view.getId();
        dismiss();
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        Log.d(DB_GBookmarks.LOG_TAG, "Dialog 1: onCancel");
    }
}
