package ing.galgaev.quran.dialog;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import android.util.SparseBooleanArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.ListAdapter;
import android.widget.ListView;
import androidx.appcompat.app.AppCompatDialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.activity.Show_other_pref;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.saview.VaiToast;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class DialogMushaf extends AppCompatDialogFragment implements View.OnClickListener {
    public static final String AUDIO_PREF_KEY = "audio_pref";
    public static final String DB_TXT_FOLDER = "dbx/";
    public static final String DB_URL_BEGIN = "http://s757007813.onlinehome.us/txt/dbx/";
    public static final int DIALOG_FRAGMENT_PROGRESS = 10001;
    public static final String DIALOG_PROGRESS_DB_TXT = "text_version";
    public static final String DIALOG_PROGRESS_LOCAL_PATH = "data_locale_path";
    public static final String DIALOG_PROGRESS_TXT_KEY_TYPE = "text_type";
    public static final String DIALOG_PROGRESS_URL = "data_url";
    public static final String DIALOG_PROGRESS_ZIP_FILE = "file_in_zip";
    public static final String MULTI_TEXTS_KEY = "Text_On_arr";
    public static final String MUSHAF_KEY = "Choose_Quran_text";
    public static final String PEREVOD_KEY = "Choose_Perevod";
    public static final String TAFSIR_KEY = "Choose_Tafsir";
    public static final String TEXT_ARABIC = "Choose_Quran_text";
    public static final String TEXT_CHANGE_VER = "whatext";
    public static final String TEXT_PEREVOD = "Choose_Perevod";
    public static final String TEXT_TAFSIR = "Choose_Tafsir";
    private static String VAI_QURAN_DIR;
    String curentText;
    ListView lvMain;
    private String prishol_Ot;
    private String prishol_Ot_Audio;
    SharedPreferences sPref;
    private List<String> textsList;
    int[] titlesLV;
    String[] valuesLV;
    private String whatTextChoose;
    public static final String MULTI_TEXTS_DEF = Mushaf.P_KULIEV_NEW.key + ";" + Mushaf.P_ADEL.key + ";" + Mushaf.T_KASIR_RU.key;
    public static final String[] VALUES_FIND_IN = {Mushaf.P_KULIEV_OLD.key, Mushaf.P_KULIEV_NEW.key, Mushaf.P_ADEL.key, Mushaf.T_SAADI_RU.key, Mushaf.T_KASIR_RU.key, Mushaf.T_SAADI_AR.key, Mushaf.T_BAGHAWY_AR.key, Mushaf.T_WASEET_AR.key, Mushaf.T_QURTUBI_AR.key, Mushaf.T_MUYASSAR_AR.key, Mushaf.T_TABARI_AR.key, Mushaf.T_TANWEER_AR.key, Mushaf.P_MUSAYEV_AZ.key, Mushaf.P_ENGLISH_SAHIN_INT.key, Mushaf.P_ENGLISH_KHAN_HILALI.key};
    public static final int[] TITLES_FIND_IN = {Mushaf.P_KULIEV_OLD.tit_id, Mushaf.P_KULIEV_NEW.tit_id, Mushaf.P_ADEL.tit_id, Mushaf.P_ENGLISH_SAHIN_INT.tit_id, Mushaf.P_ENGLISH_KHAN_HILALI.tit_id, Mushaf.T_SAADI_RU.tit_id, Mushaf.T_KASIR_RU.tit_id, Mushaf.T_SAADI_AR.tit_id, Mushaf.T_KASIR_AR.tit_id, Mushaf.T_QURTUBI_AR.tit_id, Mushaf.T_TABARI_AR.tit_id, Mushaf.T_TANWEER_AR.tit_id, Mushaf.T_BAGHAWY_AR.tit_id, Mushaf.T_WASEET_AR.tit_id, Mushaf.T_MUYASSAR_AR.tit_id};
    String[] mushafValArMore = {Mushaf.QW_WORDS_TRANS.key, Mushaf.QW_WORDS_TRANS_ING.key, Mushaf.QW_WORDS.key, Mushaf.Q_UTHMAN_TJVD.key, Mushaf.Q_SIMPLE_EXCH.key, Mushaf.Q_TURKI.key, Mushaf.Q_UTHMAN_ME.key, Mushaf.Q_UTHMAN.key, Mushaf.Q_CLEAN.key};
    int[] titlesArMore = {Mushaf.QW_WORDS_TRANS.tit_id, Mushaf.QW_WORDS_TRANS_ING.tit_id, Mushaf.QW_WORDS.tit_id, Mushaf.Q_UTHMAN_TJVD.tit_id, Mushaf.Q_SIMPLE_EXCH.tit_id, Mushaf.Q_TURKI.tit_id, Mushaf.Q_UTHMAN_ME.tit_id, Mushaf.Q_UTHMAN.tit_id, Mushaf.Q_CLEAN.tit_id};
    String[] mushafValAr = {Mushaf.Q_UTHMAN_TJVD.key, Mushaf.QW_WORDS.key, Mushaf.Q_SIMPLE_EXCH.key, Mushaf.Q_TURKI.key, Mushaf.Q_UTHMAN_ME.key, Mushaf.Q_UTHMAN.key, Mushaf.Q_CLEAN.key};
    int[] titlesAr = {Mushaf.Q_UTHMAN_TJVD.tit_id, Mushaf.QW_WORDS.tit_id, Mushaf.Q_SIMPLE_EXCH.tit_id, Mushaf.Q_TURKI.tit_id, Mushaf.Q_UTHMAN_ME.tit_id, Mushaf.Q_UTHMAN.tit_id, Mushaf.Q_CLEAN.tit_id};
    String[] valMushaf_ListMiX = {Mushaf.Q_SIMPLE_EXCH.key, Mushaf.Q_UTHMAN.key, Mushaf.Q_UTHMAN_ME.key, Mushaf.Q_TURKI.key, Mushaf.Q_UTHMAN_TJVD.key};
    int[] titlesMushaf_ListMiX = {Mushaf.Q_SIMPLE_EXCH.tit_id, Mushaf.Q_UTHMAN.tit_id, Mushaf.Q_UTHMAN_ME.tit_id, Mushaf.Q_TURKI.tit_id, Mushaf.Q_UTHMAN_TJVD.tit_id};
    final String[] VALUES_PEREVODI = {Mushaf.P_KULIEV_OLD.key, Mushaf.P_KULIEV_NEW.key, Mushaf.P_ADEL.key, Mushaf.P_MUSAYEV_AZ.key, Mushaf.P_ENGLISH_SAHIN_INT.key, Mushaf.P_ENGLISH_KHAN_HILALI.key};
    final int[] TITLES_PEREVODI = {Mushaf.P_KULIEV_OLD.tit_id, Mushaf.P_KULIEV_NEW.tit_id, Mushaf.P_ADEL.tit_id, Mushaf.P_MUSAYEV_AZ.tit_id, Mushaf.P_ENGLISH_SAHIN_INT.tit_id, Mushaf.P_ENGLISH_KHAN_HILALI.tit_id};
    final String[] VALUES_TAFSIRS = {Mushaf.T_SAADI_RU.key, Mushaf.T_KASIR_RU.key, Mushaf.T_SAADI_AR.key, Mushaf.T_KASIR_AR.key, Mushaf.T_QURTUBI_AR.key, Mushaf.T_TABARI_AR.key, Mushaf.T_TANWEER_AR.key, Mushaf.T_BAGHAWY_AR.key, Mushaf.T_WASEET_AR.key, Mushaf.T_MUYASSAR_AR.key};
    final int[] TITLES_TAFSIRS = {Mushaf.T_SAADI_RU.tit_id, Mushaf.T_KASIR_RU.tit_id, Mushaf.T_SAADI_AR.tit_id, Mushaf.T_KASIR_AR.tit_id, Mushaf.T_QURTUBI_AR.tit_id, Mushaf.T_TABARI_AR.tit_id, Mushaf.T_TANWEER_AR.tit_id, Mushaf.T_BAGHAWY_AR.tit_id, Mushaf.T_WASEET_AR.tit_id, Mushaf.T_MUYASSAR_AR.tit_id};
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;

    public enum Mushaf {
        Q_SIMPLE_EXCH("SuraSimpleExch", "fonts/Quran_10.ttf", R.string.tit_simlple, "#add8e6"),
        Q_UTHMAN("SuraUthmani", "fonts/Quran_10.ttf", R.string.tit_osmani, "#ffffff"),
        Q_UTHMAN_ME("SuraUthmaniMe", "fonts/Quran_11.ttf", R.string.tit_osmani_exp, "#add8e6"),
        Q_TURKI("SuraTurki", "fonts/Quran_2.ttf", R.string.tit_turkish, "#ffffff"),
        Q_UTHMAN_TJVD("SuraUthmaniTjvd", "fonts/Quran_8.ttf", R.string.tit_tadzhvid, "#ffffff"),
        Q_CLEAN("SuraClean", "fonts/Quran_1.ttf", R.string.tit_no_vocaliz, "#ffffff"),
        QW_WORDS("S_Words", "fonts/Quran_8.ttf", R.string.tit_poslovni, "#ffffff"),
        QW_WORDS_TJVD("S_WordsTjvd", "fonts/Quran_8.ttf", R.string.tit_posl_tadzhvid, "#ffffff"),
        QW_WORDS_TRANS("S_WordsTrans", "fonts/Quran_8.ttf", R.string.tit_posl_translate, "#ffffff"),
        QW_WORDS_TRANS_ING("S_WordsTransInh", "fonts/Quran_8.ttf", R.string.tit_posl_translate_ing, "#ffffff"),
        P_KULIEV_NEW("ru_kuliev_new", "", R.string.tit_kuliev_new, "#add8e6"),
        P_KULIEV_OLD("ru_kuliev", "", R.string.tit_kuliev, "#add8e6"),
        P_ADEL("ru_adel", "", R.string.tit_adel_ru, "#FFF565"),
        P_MUSAYEV_AZ("quran.az.musayev.db", "", R.string.tit_musayev_az, "#FFF565"),
        P_ENGLISH_SAHIN_INT("quran.ensi.db", "", R.string.tit_eng_sahih_intrntnl, "#ffffff"),
        P_ENGLISH_KHAN_HILALI("quran.en.khanhilali.db", "", R.string.tit_eng_khan_hilali, "#ffffff"),
        PT_TRANSLITER_ENG("quran.en.transliteration.db", "", R.string.tit_latin_transliteration, "#ffffff"),
        T_SAADI_RU("tafsir_rus", "", R.string.tit_assadi_trans, "#7fe67a"),
        T_KASIR_RU("tafkasir_ru", "", R.string.tit_ibnkasir, "#7FF6FF"),
        T_SAADI_AR("quran.ar.sa3dy.db", "", R.string.tit_assadi_ar, "#ffffff"),
        T_KASIR_AR("quran.ar.ibnkathir.db", "", R.string.tit_ibnkasir_ar, "#ffffff"),
        T_QURTUBI_AR("quran.ar.qurtubi.db", "", R.string.tit_qurtubi_ar, "#ffffff"),
        T_TABARI_AR("quran.ar.tabari.db", "", R.string.tit_tabari_ar, "#ffffff"),
        T_TANWEER_AR("quran.ar.tanweer.db", "", R.string.tit_tanveer_ar, "#ffffff"),
        T_BAGHAWY_AR("quran.ar.baghawy.db", "", R.string.tit_baghawy_ar, "#ffffff"),
        T_WASEET_AR("quran.ar.waseet.db", "", R.string.tit_waseet_ar, "#ffffff"),
        T_MUYASSAR_AR("quran.muyassar.db", "", R.string.tit_muyassar_ar, "#ffffff");

        public final String color;
        public final String font;
        public final String key;
        public final int tit_id;

        public String getTitle(Context context) {
            return context.getResources().getString(this.tit_id);
        }

        Mushaf(String str, String str2, int i, String str3) {
            this.key = str;
            this.font = str2;
            this.tit_id = i;
            this.color = str3;
        }

        public static Mushaf getByKey(String str) {
            for (Mushaf mushaf : values()) {
                if (mushaf.key.equals(str)) {
                    return mushaf;
                }
            }
            return null;
        }

        public static String getTitleByKey(Context context, String str) {
            return context.getResources().getString(getByKey(str).tit_id);
        }
    }

    public static boolean isTextFromRes(String str) {
        switch (Mushaf.getByKey(str)) {
            case Q_CLEAN:
            case Q_SIMPLE_EXCH:
            case Q_UTHMAN:
            case Q_UTHMAN_ME:
            case Q_UTHMAN_TJVD:
            case Q_TURKI:
            case QW_WORDS:
            case QW_WORDS_TJVD:
            case P_KULIEV_NEW:
            case P_KULIEV_OLD:
            case P_ADEL:
                return true;
            default:
                return false;
        }
    }

    public static boolean isLocalTextData(String str) {
        int i = AnonymousClass2.$SwitchMap$ing$galgaev$quran$dialog$DialogMushaf$Mushaf[Mushaf.getByKey(str).ordinal()];
        if (i == 12 || i == 13) {
            return true;
        }
        return isTextFromRes(str);
    }

    public static boolean isZipFile(String str) {
        switch (Mushaf.getByKey(str)) {
            case P_ENGLISH_SAHIN_INT:
            case P_ENGLISH_KHAN_HILALI:
            case P_MUSAYEV_AZ:
            case PT_TRANSLITER_ENG:
            case T_MUYASSAR_AR:
                return false;
            default:
                return true;
        }
    }

    public static boolean isArabicText(String str) {
        int i = AnonymousClass2.$SwitchMap$ing$galgaev$quran$dialog$DialogMushaf$Mushaf[Mushaf.getByKey(str).ordinal()];
        switch (i) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
                return true;
            default:
                switch (i) {
                    case 18:
                    case 19:
                    case 20:
                    case 21:
                    case 22:
                    case 23:
                    case 24:
                    case 25:
                    case 26:
                    case 27:
                        return true;
                    default:
                        return false;
                }
        }
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDestroyView() {
        if (getDialog() != null && getRetainInstance()) {
            getDialog().setDismissMessage(null);
        }
        super.onDestroyView();
    }

    private void setFistChecked() {
        if (isSingleChoice()) {
            this.lvMain.setItemChecked(getKeyIndex(this.valuesLV, this.curentText), true);
            return;
        }
        for (int i = 0; i < this.valuesLV.length; i++) {
            this.lvMain.setItemChecked(i, false);
        }
        Iterator<String> it = this.textsList.iterator();
        while (it.hasNext()) {
            this.lvMain.setItemChecked(getKeyIndex(this.valuesLV, it.next()), true);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        setFistChecked();
        super.onResume();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Выберите мусхаф");
        int i = 0;
        View inflate = layoutInflater.inflate(R.layout.dialog_choose_mushaf, viewGroup, false);
        Log.d(DB_GBookmarks.LOG_TAG, "СОЗДАНИЕ ФРАГМЕНТА  DIALOG MUSHAF");
        Bundle arguments = getArguments();
        VAI_QURAN_DIR = VaiFolder.getPath_vaiQuran(getActivity());
        File file = new File(VAI_QURAN_DIR + DB_TXT_FOLDER);
        if (!file.exists()) {
            file.mkdirs();
        }
        ((Button) inflate.findViewById(R.id.bt____res_0x7f090065)).setOnClickListener(this);
        this.prishol_Ot = arguments.getString(StartQuranMode.WHAT_QURAN_KEY);
        this.prishol_Ot_Audio = arguments.getString(AUDIO_PREF_KEY);
        this.whatTextChoose = arguments.getString(TEXT_CHANGE_VER, "Choose_Quran_text");
        Log.d(DB_GBookmarks.LOG_TAG, "Что за текст " + this.whatTextChoose);
        this.sPref = getActivity().getSharedPreferences(this.prishol_Ot, 0);
        this.curentText = this.sPref.getString(this.whatTextChoose, "NONE");
        this.lvMain = (ListView) inflate.findViewById(R.id.lv_Check);
        this.lvMain.setChoiceMode(1);
        int i2 = android.R.layout.simple_list_item_single_choice;
        if (this.prishol_Ot.equals(Show_other_pref.PREF_SHOW_OTHER) && !this.whatTextChoose.equals("Choose_Quran_text")) {
            this.lvMain.setChoiceMode(2);
            String string = this.sPref.getString(MULTI_TEXTS_KEY, MULTI_TEXTS_DEF);
            this.textsList = new ArrayList();
            if (!string.isEmpty()) {
                this.textsList = new ArrayList(Arrays.asList(string.split(";")));
            }
            i2 = android.R.layout.simple_list_item_multiple_choice;
        } else {
            this.lvMain.setChoiceMode(1);
        }
        boolean z = PreferenceManager.getDefaultSharedPreferences(getActivity()).getBoolean("WBW_Enable", true);
        if (this.whatTextChoose.equals("Choose_Quran_text")) {
            this.titlesLV = this.titlesMushaf_ListMiX;
            this.valuesLV = this.valMushaf_ListMiX;
        }
        if ((this.prishol_Ot.equals("pref_Quran_Zubri") | this.prishol_Ot.equals("ing.galgaev.quran_preferences") | this.prishol_Ot.equals(Show_other_pref.PREF_SHOW_OTHER)) && this.whatTextChoose.equals("Choose_Quran_text")) {
            if (z) {
                this.titlesLV = this.titlesArMore;
                this.valuesLV = this.mushafValArMore;
            } else {
                this.titlesLV = this.titlesAr;
                this.valuesLV = this.mushafValAr;
            }
        }
        if (this.whatTextChoose.equals("Choose_Perevod")) {
            this.titlesLV = this.TITLES_PEREVODI;
            this.valuesLV = this.VALUES_PEREVODI;
        } else if (this.whatTextChoose.equals("Choose_Tafsir")) {
            this.titlesLV = this.TITLES_TAFSIRS;
            this.valuesLV = this.VALUES_TAFSIRS;
        }
        String[] strArr = new String[this.titlesLV.length];
        while (true) {
            int[] iArr = this.titlesLV;
            if (i < iArr.length) {
                strArr[i] = getString(iArr[i]);
                i++;
            } else {
                this.lvMain.setAdapter((ListAdapter) new ArrayAdapter(getActivity(), i2, strArr));
                this.lvMain.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.dialog.DialogMushaf.1
                    @Override // android.widget.AdapterView.OnItemClickListener
                    public void onItemClick(AdapterView<?> adapterView, View view, int i3, long j) {
                        Log.d(DB_GBookmarks.LOG_TAG, "prefBackSimple setOnItemSelectedListener ");
                        if (DialogMushaf.this.isSingleChoice()) {
                            DialogMushaf dialogMushaf = DialogMushaf.this;
                            dialogMushaf.setOneMushaf(dialogMushaf.sPref, DialogMushaf.this.valuesLV[i3]);
                            return;
                        }
                        String str = DialogMushaf.this.valuesLV[i3];
                        SparseBooleanArray checkedItemPositions = DialogMushaf.this.lvMain.getCheckedItemPositions();
                        for (int i4 = 0; i4 < DialogMushaf.this.titlesLV.length; i4++) {
                            if (checkedItemPositions.valueAt(i4)) {
                                if (!DialogMushaf.this.textsList.contains(DialogMushaf.this.valuesLV[i4])) {
                                    DialogMushaf.this.textsList.add(DialogMushaf.this.valuesLV[i4]);
                                }
                            } else if (DialogMushaf.this.textsList.contains(DialogMushaf.this.valuesLV[i4])) {
                                DialogMushaf.this.textsList.remove(DialogMushaf.this.valuesLV[i4]);
                            }
                        }
                        SharedPreferences.Editor edit = DialogMushaf.this.sPref.edit();
                        if (DialogMushaf.isLocalTextData(str)) {
                            edit.putString(DialogMushaf.MULTI_TEXTS_KEY, TextUtils.join(";", DialogMushaf.this.textsList)).apply();
                        } else {
                            DialogMushaf dialogMushaf2 = DialogMushaf.this;
                            dialogMushaf2.checkAndSet(DialogMushaf.MULTI_TEXTS_KEY, str, dialogMushaf2.sPref.edit(), DialogMushaf.isZipFile(str));
                        }
                    }
                });
                return inflate;
            }
        }
    }

    boolean isSingleChoice() {
        return this.lvMain.getChoiceMode() == 1;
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

    public void setOneMushaf(SharedPreferences sharedPreferences, String str) {
        Mushaf byKey = Mushaf.getByKey(str);
        SharedPreferences.Editor edit = sharedPreferences.edit();
        switch (byKey) {
            case Q_CLEAN:
                edit.putString("Choose_Quran_text", Mushaf.Q_CLEAN.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.Q_CLEAN.font).apply();
                break;
            case Q_SIMPLE_EXCH:
                edit.putString("Choose_Quran_text", Mushaf.Q_SIMPLE_EXCH.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.Q_SIMPLE_EXCH.font).putInt(MenuF_Fonts.POSITION_KEY_ARAB, 0).apply();
                break;
            case Q_UTHMAN:
                edit.putString("Choose_Quran_text", Mushaf.Q_UTHMAN.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.Q_UTHMAN.font).apply();
                break;
            case Q_UTHMAN_ME:
                edit.putString("Choose_Quran_text", Mushaf.Q_UTHMAN_ME.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.Q_UTHMAN_ME.font).putInt(MenuF_Fonts.POSITION_KEY_ARAB, 1).apply();
                break;
            case Q_UTHMAN_TJVD:
                edit.putString("Choose_Quran_text", Mushaf.Q_UTHMAN_TJVD.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.Q_UTHMAN_TJVD.font).putInt(MenuF_Fonts.POSITION_KEY_ARAB, 1).apply();
                break;
            case Q_TURKI:
                edit.putString("Choose_Quran_text", Mushaf.Q_TURKI.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.Q_TURKI.font).apply();
                break;
            case QW_WORDS:
                edit.putString("Choose_Quran_text", Mushaf.QW_WORDS.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.QW_WORDS.font);
                setDefWordChtec(getActivity(), sharedPreferences, edit);
                edit.apply();
                break;
            case QW_WORDS_TJVD:
                edit.putString("Choose_Quran_text", Mushaf.QW_WORDS_TJVD.key);
                edit.putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.QW_WORDS_TJVD.font);
                edit.apply();
                break;
            case P_KULIEV_NEW:
                edit.putString("Choose_Perevod", Mushaf.P_KULIEV_NEW.key);
                DialogSelectAudioTranslate.setAudioTranslate(getActivity(), this.prishol_Ot_Audio, AudioDlg_Activity.TEXT_TRANSLATE_NEW);
                edit.apply();
                break;
            case P_KULIEV_OLD:
                edit.putString("Choose_Perevod", Mushaf.P_KULIEV_OLD.key);
                DialogSelectAudioTranslate.setAudioTranslate(getActivity(), this.prishol_Ot_Audio, AudioDlg_Activity.TEXT_TRANSLATE_OLD);
                edit.apply();
                break;
            case P_ADEL:
                edit.putString("Choose_Perevod", Mushaf.P_ADEL.key);
                edit.apply();
                break;
            case T_SAADI_RU:
                edit.putString("Choose_Tafsir", Mushaf.T_SAADI_RU.key);
                setRuFontPerevod(edit);
                break;
            case T_KASIR_RU:
                edit.putString("Choose_Tafsir", Mushaf.T_KASIR_RU.key);
                setRuFontPerevod(edit);
                break;
            case P_ENGLISH_SAHIN_INT:
                checkAndSet("Choose_Perevod", Mushaf.P_ENGLISH_SAHIN_INT.key, edit, isZipFile(Mushaf.P_ENGLISH_SAHIN_INT.key));
                break;
            case P_ENGLISH_KHAN_HILALI:
                checkAndSet("Choose_Perevod", Mushaf.P_ENGLISH_KHAN_HILALI.key, edit, isZipFile(Mushaf.P_ENGLISH_KHAN_HILALI.key));
                break;
            case P_MUSAYEV_AZ:
                edit.putString(MenuF_Fonts.FONT_KEY_PEREVOD, MenuF_Fonts.Q_FONT_EMPTY);
                edit.apply();
                checkAndSet("Choose_Perevod", Mushaf.P_MUSAYEV_AZ.key, edit, isZipFile(Mushaf.P_MUSAYEV_AZ.key));
                break;
            case PT_TRANSLITER_ENG:
                checkAndSet("Choose_Perevod", Mushaf.PT_TRANSLITER_ENG.key, edit, isZipFile(Mushaf.PT_TRANSLITER_ENG.key));
                break;
            case T_MUYASSAR_AR:
                checkAndSet("Choose_Tafsir", Mushaf.T_MUYASSAR_AR.key, edit, isZipFile(Mushaf.T_MUYASSAR_AR.key));
                setArabicFontTafsir(edit);
                break;
            case QW_WORDS_TRANS:
                edit.putString("Choose_Quran_text", Mushaf.QW_WORDS_TRANS.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.QW_WORDS_TRANS.font).putInt(MenuF_Fonts.POSITION_KEY_ARAB, 0).putString(MenuF_Fonts.FONT_KEY_PEREVOD, MenuF_Fonts.RU_FONT_23).putBoolean(MenuF_Visibility.TRANSLATE_VIS, true);
                edit.apply();
                break;
            case QW_WORDS_TRANS_ING:
                edit.putString("Choose_Quran_text", Mushaf.QW_WORDS_TRANS_ING.key).putString(MenuF_Fonts.FONT_KEY_ARAB, Mushaf.QW_WORDS_TRANS_ING.font).putInt(MenuF_Fonts.POSITION_KEY_ARAB, 0).putString(MenuF_Fonts.FONT_KEY_PEREVOD, MenuF_Fonts.RU_FONT_23).putBoolean(MenuF_Visibility.TRANSLATE_VIS, true);
                setDefWordChtec(getActivity(), sharedPreferences, edit);
                edit.apply();
                break;
            case T_SAADI_AR:
                checkAndSet("Choose_Tafsir", Mushaf.T_SAADI_AR.key, edit, isZipFile(Mushaf.T_SAADI_AR.key));
                setArabicFontTafsir(edit);
                break;
            case T_KASIR_AR:
                checkAndSet("Choose_Tafsir", Mushaf.T_KASIR_AR.key, edit, isZipFile(Mushaf.T_KASIR_AR.key));
                setArabicFontTafsir(edit);
                break;
            case T_QURTUBI_AR:
                checkAndSet("Choose_Tafsir", Mushaf.T_QURTUBI_AR.key, edit, isZipFile(Mushaf.T_QURTUBI_AR.key));
                setArabicFontTafsir(edit);
                break;
            case T_TABARI_AR:
                checkAndSet("Choose_Tafsir", Mushaf.T_TABARI_AR.key, edit, isZipFile(Mushaf.T_TABARI_AR.key));
                setArabicFontTafsir(edit);
                break;
            case T_TANWEER_AR:
                checkAndSet("Choose_Tafsir", Mushaf.T_TANWEER_AR.key, edit, isZipFile(Mushaf.T_TANWEER_AR.key));
                setArabicFontTafsir(edit);
                break;
            case T_BAGHAWY_AR:
                checkAndSet("Choose_Tafsir", Mushaf.T_BAGHAWY_AR.key, edit, isZipFile(Mushaf.T_BAGHAWY_AR.key));
                setArabicFontTafsir(edit);
                break;
            case T_WASEET_AR:
                checkAndSet("Choose_Tafsir", Mushaf.T_WASEET_AR.key, edit, isZipFile(Mushaf.T_WASEET_AR.key));
                setArabicFontTafsir(edit);
                break;
        }
    }

    private void setArabicFontTafsir(SharedPreferences.Editor editor) {
        editor.putString(MenuF_Fonts.FONT_KEY_TAFSIR, "fonts/Quran_1.ttf");
        editor.apply();
    }

    public static void setRuFontPerevod(SharedPreferences.Editor editor) {
        editor.putString(MenuF_Fonts.FONT_KEY_TAFSIR, MenuF_Fonts.RU_FONT_23);
        editor.apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkAndSet(String str, String str2, SharedPreferences.Editor editor, boolean z) {
        if (new File(dbPathMaker(getActivity(), str2)).exists()) {
            if (isSingleChoice()) {
                editor.putString(str, str2);
            } else {
                editor.putString(MULTI_TEXTS_KEY, TextUtils.join(";", this.textsList));
            }
            editor.apply();
            return;
        }
        dowloadDialog(str, str2, z);
    }

    private void dowloadDialog(String str, String str2, boolean z) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getActivity().getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            String str3 = z ? ".zip" : "";
            Log.d(DB_GBookmarks.LOG_TAG, "Пробую загрузить " + dbPathMaker(getActivity(), str2) + str3);
            DialogDowloadProgress newInstance = DialogDowloadProgress.newInstance(z, str, str2, DB_URL_BEGIN + str2 + str3, dbPathMaker(getActivity(), str2) + str3);
            newInstance.setTargetFragment(this, DIALOG_FRAGMENT_PROGRESS);
            newInstance.show(getFragmentManager(), "DialogDowloadProgress");
            return;
        }
        new VaiToast(getActivity(), "Включите Интернет", 80, 100);
    }

    public static String dbPathMaker(Context context, String str) {
        String str2 = VAI_QURAN_DIR + DB_TXT_FOLDER + str;
        if (context != null) {
            str2 = VaiFolder.getPath_vaiQuran(context) + DB_TXT_FOLDER + str;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Адрес базы Данных - " + str2);
        return str2;
    }

    public static void setDefWordChtec(Context context, SharedPreferences sharedPreferences, SharedPreferences.Editor editor) {
        if (contains(AudioDlg_Activity.CHTECI_WORDS_INDX, sharedPreferences.getInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, -1))) {
            return;
        }
        editor.putString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, sharedPreferences.getString("Last_SelectedChtecInterval", "Husary_Muallim_128kbps"));
        editor.putInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, sharedPreferences.getInt("Last_Indx_Chtec_Interval", 31));
        new VaiToast(context, "Cписок чтецов - Пословной Мусхаф", 80, 100, 0);
    }

    private static boolean contains(int[] iArr, int i) {
        for (int i2 : iArr) {
            if (i2 == i) {
                return true;
            }
        }
        return false;
    }

    private int getKeyIndex(String[] strArr, String str) {
        int length = strArr.length;
        int i = 0;
        for (int i2 = 0; i2 < length && !strArr[i2].equals(str); i2++) {
            i++;
        }
        return i;
    }

    public static boolean isExistDB(Context context, String str) {
        try {
            if (isLocalTextData(str)) {
                return true;
            }
            return new File(VaiFolder.getPath_vaiQuran(context) + DB_TXT_FOLDER + str).exists();
        } catch (NullPointerException unused) {
            return false;
        }
    }

    public static String textAvailableCheck(Context context, String str, String str2) {
        return !isExistDB(context, str) ? str2 : str;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        if (i != 10001) {
            return;
        }
        if (i2 == -1) {
            String stringExtra = intent.getStringExtra(DIALOG_PROGRESS_TXT_KEY_TYPE);
            String stringExtra2 = intent.getStringExtra(DIALOG_PROGRESS_DB_TXT);
            checkAndSet(stringExtra, stringExtra2, this.sPref.edit(), isZipFile(stringExtra2));
        } else if (i2 == 0) {
            new VaiToast(getActivity(), getString(R.string.msg_dowload_error), 80, 100, 0);
        }
    }
}
