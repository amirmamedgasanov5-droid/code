package ing.galgaev.quran.common;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.text.Html;
import android.widget.Toast;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.objects.ModelShareQuran;
import ing.galgaev.quran.objects.Panel_Construction;
import java.util.List;

/* loaded from: classes.dex */
public class SharingCopyQuran {
    private static final String TEXT_NOT_PUBLIC = "ЭТОТ СМЫСЛОВОЙ ПЕРЕВОД НЕ ГОТОВ ОКОНЧАТЕЛЬНО";
    int ayaNum;
    Context ctx;
    boolean isTafsirVis;
    boolean isToUpperCase;
    private KoranResInst res;
    ModelShareQuran shareModel;
    int suraNum;
    String QURAN = "Quran - ";
    String SMISLI = "Коран - Смысловой перевод - ";
    String TAFSIR = "Толкование - ";
    boolean isArabVis = false;
    boolean isPerevodVis = false;
    boolean isPNGvis = false;
    StringBuilder zagolovokTexta = new StringBuilder();
    StringBuilder teloTexta = new StringBuilder();

    public SharingCopyQuran(Context context, ModelShareQuran modelShareQuran) {
        this.isTafsirVis = false;
        this.ctx = context;
        this.res = KoranResInst.getInstance(this.ctx);
        sPrefCheck();
        this.shareModel = modelShareQuran;
        this.suraNum = modelShareQuran.get_nSura();
        this.ayaNum = modelShareQuran.get_nAya();
        if (this.shareModel.getOneTxtTafsir() == null) {
            this.isTafsirVis = false;
        }
        createSubject_Title(UtilsTime.PROBEL + this.suraNum + ":" + this.ayaNum);
        createBody_Content();
    }

    public SharingCopyQuran(Context context, List<ModelShareQuran> list) {
        this.isTafsirVis = false;
        this.ctx = context;
        this.res = KoranResInst.getInstance(context);
        sPrefCheck();
        int size = list.size();
        for (int i = 0; i < size; i++) {
            this.shareModel = list.get(i);
            this.suraNum = this.shareModel.get_nSura();
            this.ayaNum = this.shareModel.get_nAya();
            if (this.shareModel.getOneTxtTafsir() == null) {
                this.isTafsirVis = false;
            }
            if (i == 0) {
                StringBuilder sb = new StringBuilder();
                sb.append(" [");
                sb.append(this.suraNum);
                sb.append(" : ");
                sb.append(this.ayaNum);
                sb.append(size > 1 ? "-" + ((this.ayaNum + size) - 1) : "");
                sb.append("]");
                createSubject_Title(sb.toString());
            }
            createBody_Content();
        }
    }

    void createSubject_Title(String str) {
        if (this.isTafsirVis) {
            this.zagolovokTexta.append(this.TAFSIR + getTitle(this.shareModel.getKeyTfs()) + "\r " + this.res.getSurTitleOne_Perevod(this.suraNum - 1) + str);
        } else if (this.isPerevodVis) {
            this.zagolovokTexta.append(this.SMISLI + this.res.getSurTitleOne_Perevod(this.suraNum - 1) + str);
        } else if (this.isArabVis | this.isPNGvis) {
            this.zagolovokTexta.append(this.QURAN + str + UtilsTime.PROBEL + this.res.getSurTitleOne_Arabic(this.suraNum - 1));
        }
        this.zagolovokTexta.append("\n \n");
    }

    private String getTitle(String str) {
        return this.ctx.getString(DialogMushaf.Mushaf.getByKey(str).tit_id);
    }

    void createBody_Content() {
        String str;
        String str2;
        if (this.isArabVis || this.isPNGvis) {
            if (this.shareModel.getOneTxtAya() != null) {
                str2 = "" + this.shareModel.getOneTxtAya();
            } else {
                str2 = "" + this.res.getTextByNameKey(DialogMushaf.Mushaf.Q_SIMPLE_EXCH.key, this.shareModel.get_nSura())[this.shareModel.get_nAya() - 1];
            }
            str = str2 + "<br/>";
        } else {
            str = "";
        }
        if (this.isPerevodVis) {
            if (this.shareModel.getKeyPerevod().equals(DialogMushaf.Mushaf.P_KULIEV_NEW.key)) {
                this.shareModel.setTxtPerevod(TEXT_NOT_PUBLIC);
            }
            if (this.shareModel.getKeyPerevod().equals(DialogMushaf.Mushaf.P_ADEL.key)) {
                ModelShareQuran modelShareQuran = this.shareModel;
                modelShareQuran.setTxtPerevod(modelShareQuran.getOneTxtPerevod().replaceAll("#", ""));
            }
            if (this.isTafsirVis) {
                if (this.isToUpperCase) {
                    ModelShareQuran modelShareQuran2 = this.shareModel;
                    modelShareQuran2.setTxtPerevod(Html.fromHtml(modelShareQuran2.getOneTxtPerevod()).toString().toUpperCase());
                } else {
                    ModelShareQuran modelShareQuran3 = this.shareModel;
                    modelShareQuran3.setTxtPerevod(Html.fromHtml(modelShareQuran3.getOneTxtPerevod()).toString());
                }
            }
            str = str + "<br/>" + this.shareModel.getOneTxtPerevod() + "<br/>";
        }
        if (this.isTafsirVis && this.shareModel.getOneTxtTafsir().length() > 5) {
            str = str + "<br/>" + this.shareModel.getOneTxtTafsir() + "<br/>";
        }
        this.teloTexta.append(Html.fromHtml(str + "<br/>&nbsp;&nbsp;&nbsp;&nbsp;(" + this.res.getSurTitleOne_Transliteration(this.suraNum - 1) + ", аят " + this.ayaNum + ")<br/><br/><br/>").toString());
    }

    public void shareNow() {
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType("text/plain");
        intent.putExtra("android.intent.extra.SUBJECT", this.zagolovokTexta.toString());
        StringBuilder sb = this.zagolovokTexta;
        sb.append("\r" + ((Object) this.teloTexta));
        intent.putExtra("android.intent.extra.TEXT", sb.toString());
        this.ctx.startActivity(Intent.createChooser(intent, Panel_Construction.TEXT_SHARE));
    }

    public void copyNow() {
        Toast.makeText(this.ctx, "Скопировано в буфер обмена", 0).show();
        ClipboardManager clipboardManager = (ClipboardManager) this.ctx.getSystemService("clipboard");
        StringBuilder sb = this.zagolovokTexta;
        sb.append("\r" + ((Object) this.teloTexta));
        clipboardManager.setPrimaryClip(ClipData.newPlainText("Коран - Тафсир", sb));
    }

    void sPrefCheck() {
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(this.ctx);
        this.isTafsirVis = defaultSharedPreferences.getBoolean(MenuF_Visibility.TAFSIR_VIS, true);
        this.isArabVis = defaultSharedPreferences.getBoolean(MenuF_Visibility.ARAB_VIS, true);
        this.isPerevodVis = defaultSharedPreferences.getBoolean(MenuF_Visibility.TRANSLATE_VIS, true);
        this.isPNGvis = defaultSharedPreferences.getBoolean(MenuF_Visibility.PNG_AYA_VIS, false);
        this.isToUpperCase = defaultSharedPreferences.getBoolean("isToUpperCaseChb", true);
    }
}
