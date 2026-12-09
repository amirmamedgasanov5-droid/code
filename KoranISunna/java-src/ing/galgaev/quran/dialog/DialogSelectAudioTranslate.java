package ing.galgaev.quran.dialog;

import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.ListAdapter;
import android.widget.ListView;
import com.google.android.material.bottomsheet.BottomSheetDialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;
import java.util.Set;

/* loaded from: classes.dex */
public class DialogSelectAudioTranslate extends BottomSheetDialogFragment implements View.OnClickListener {
    public static final String MSG_NEW_TAFSIR_AUDIO = "1 - <b>5</b>, 12, <b>15</b> - 114";
    private static final String PEREVODI_RANDOM_SWITCH = "translates_random";
    private static final String PEREVOD_VER_KULIEV_NEW = "ru_smisli_new";
    private static final String PEREVOD_VER_KULIEV_OLD = "ru_smisli_old";
    public static final String TAFSIR_VER_KULIEV_NEW = "ru_tafsir_new";
    private static final String TAFSIR_VER_KULIEV_OLD = "ru_tafsir_old";
    private Set<String> allTextSet;
    ListView lvMain;
    private String prishol_Ot_Audio;
    String[] titlesLV;
    String[] valuesLV;
    final String[] VALUES_PEREVODI = {PEREVOD_VER_KULIEV_OLD, PEREVOD_VER_KULIEV_NEW, TAFSIR_VER_KULIEV_OLD, TAFSIR_VER_KULIEV_NEW};
    final String[] TITLES_PEREVODI = {"Смысловой перевод (Кулиев) - 2009 г.", "Смысловой перевод (Кулиев) - 2016 г.", " Толкование ас-Саади аудио - 2010 г.", " Толкование ас-Саади аудио - 2014 г."};
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDestroyView() {
        if (getDialog() != null && getRetainInstance()) {
            getDialog().setDismissMessage(null);
        }
        super.onDestroyView();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Выберите мусхаф");
        View inflate = layoutInflater.inflate(R.layout.dialog_choose_mushaf, viewGroup, false);
        Log.d(DB_GBookmarks.LOG_TAG, "СОЗДАНИЕ ФРАГМЕНТА  DIALOG MUSHAF");
        Bundle arguments = getArguments();
        ((Button) inflate.findViewById(R.id.bt____res_0x7f090065)).setOnClickListener(this);
        this.prishol_Ot_Audio = arguments.getString(DialogMushaf.AUDIO_PREF_KEY);
        this.lvMain = (ListView) inflate.findViewById(R.id.lv_Check);
        this.lvMain.setChoiceMode(2);
        this.titlesLV = this.TITLES_PEREVODI;
        this.valuesLV = this.VALUES_PEREVODI;
        this.lvMain.setAdapter((ListAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_list_item_multiple_choice, this.titlesLV));
        this.lvMain.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.dialog.DialogSelectAudioTranslate.1
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                Log.d(DB_GBookmarks.LOG_TAG, "prefBackSimple setOnItemSelectedListener ");
                DialogSelectAudioTranslate dialogSelectAudioTranslate = DialogSelectAudioTranslate.this;
                dialogSelectAudioTranslate.setOneMushaf(dialogSelectAudioTranslate.valuesLV[i]);
            }
        });
        setFistChecked();
        return inflate;
    }

    private void setFistChecked() {
        SharedPreferences sharedPreferences = getActivity().getSharedPreferences(this.prishol_Ot_Audio, 0);
        String string = sharedPreferences.getString(AudioDlg_Activity.SELECTED_TEXT_TRANSLATE, AudioDlg_Activity.TEXT_TRANSLATE_OLD);
        String string2 = sharedPreferences.getString(AudioDlg_Activity.SELECTED_TEXT_TRANSLATE_TAFSIR, AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD);
        int i = !string.equals(AudioDlg_Activity.TEXT_TRANSLATE_OLD) ? 1 : 0;
        int i2 = string2.equals(AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD) ? 2 : 3;
        this.lvMain.setItemChecked(i, true);
        this.lvMain.setItemChecked(i2, true);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (id == R.id.bt_cancel) {
            dismiss();
        } else {
            if (id != R.id.bt____res_0x7f090065) {
                return;
            }
            dismiss();
        }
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

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public String setOneMushaf(String str) {
        char c;
        switch (str.hashCode()) {
            case -1151219328:
                if (str.equals(TAFSIR_VER_KULIEV_NEW)) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case -1151218169:
                if (str.equals(TAFSIR_VER_KULIEV_OLD)) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -158283426:
                if (str.equals(PEREVOD_VER_KULIEV_NEW)) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case -158282267:
                if (str.equals(PEREVOD_VER_KULIEV_OLD)) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        if (c == 0) {
            this.lvMain.setItemChecked(1, false);
            String str2 = this.TITLES_PEREVODI[0];
            setAudioTranslate(getActivity(), this.prishol_Ot_Audio, AudioDlg_Activity.TEXT_TRANSLATE_OLD);
            return str2;
        }
        if (c == 1) {
            this.lvMain.setItemChecked(0, false);
            String str3 = this.TITLES_PEREVODI[1];
            setAudioTranslate(getActivity(), this.prishol_Ot_Audio, AudioDlg_Activity.TEXT_TRANSLATE_NEW);
            return str3;
        }
        if (c == 2) {
            this.lvMain.setItemChecked(3, false);
            String str4 = this.TITLES_PEREVODI[2];
            setAudioTafsir(getActivity(), this.prishol_Ot_Audio, AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD);
            return str4;
        }
        if (c != 3) {
            return null;
        }
        this.lvMain.setItemChecked(2, false);
        String str5 = this.TITLES_PEREVODI[3];
        setAudioTafsir(getActivity(), this.prishol_Ot_Audio, AudioDlg_Activity.TEXT_TRANS_TAFSIR_NEW);
        showToast(getActivity(), MSG_NEW_TAFSIR_AUDIO);
        return str5;
    }

    public static void setAudioTranslate(Context context, String str, String str2) {
        SharedPreferences.Editor edit = context.getSharedPreferences(str, 0).edit();
        edit.putString(AudioDlg_Activity.SELECTED_TEXT_TRANSLATE, str2);
        edit.apply();
        showToast(context, "Чтец смыслового перевода изменен");
    }

    private static void showToast(Context context, String str) {
        new VaiToast(context, str, 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS, 0);
    }

    public static void setAudioTafsir(Context context, String str, String str2) {
        SharedPreferences.Editor edit = context.getSharedPreferences(str, 0).edit();
        edit.putString(AudioDlg_Activity.SELECTED_TEXT_TRANSLATE_TAFSIR, str2);
        edit.apply();
    }
}
