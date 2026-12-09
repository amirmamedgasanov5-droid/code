package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.TextView;
import androidx.fragment.app.DialogFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;

/* loaded from: classes.dex */
public class DialogSendMail extends DialogFragment {
    public static final String MAIL_ADR_KEY = "mail_to";
    public static final String MAIL_AYA = "send_comment_ayah";
    public static final String MAIL_CTX_KEY = "cntxt";
    public static final String MAIL_SURA = "send_comment_sura";
    int aya;
    int sura;
    String attention = "<b>Примите к сведению!</b><br/><br/><i>Составляя письмо, стремитесь быть полезными.</i><br/><br/><small>Комментарий не подразумевает ответ.";
    String headMail = "<br/><small><small><p>Опишите ваше замечание, с доводами.</p></small></small><br/> اَلسَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللهِ وَبَرَكَاتُهُ<br/><br/>Мне кажется, текст к Суре ";
    String endMail = "<br/><font color=\"#b8860b\"><b>ваш комментарий</b></font>";

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("Замечание к переводу");
        View inflate = layoutInflater.inflate(R.layout.dialog_transl_mail_to, viewGroup, false);
        ((TextView) inflate.findViewById(R.id.tv_mail_transl)).setText(Html.fromHtml(this.attention));
        Bundle arguments = getArguments();
        final String string = arguments.getString(MAIL_ADR_KEY);
        final String string2 = arguments.getString(MAIL_CTX_KEY);
        this.sura = arguments.getInt(MAIL_SURA);
        this.aya = arguments.getInt(MAIL_AYA);
        ((Button) inflate.findViewById(R.id.btnSendMail)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogSendMail.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                DialogSendMail.this.sendMail(string, string2);
            }
        });
        return inflate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendMail(String str, String str2) {
        Intent intent = new Intent("android.intent.action.SENDTO", Uri.fromParts("mailto", str, null));
        intent.putExtra("android.intent.extra.SUBJECT", "mobileApp. Quran & Sunna - useRemark");
        intent.putExtra("android.intent.extra.TEXT", Html.fromHtml(bodyMail(str2)));
        getActivity().startActivity(Intent.createChooser(intent, "Выберите почтовую службу:"));
        dismiss();
    }

    private String bodyMail(String str) {
        return str + this.headMail + KoranResInst.getInstance(getActivity()).getSursTitles_Arabic()[this.sura - 1] + UtilsTime.PROBEL + this.sura + " аят " + this.aya + "," + this.endMail;
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        Log.d(Log.MY_LOGS, "Dialog 1: onCancel");
    }
}
