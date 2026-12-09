package ing.galgaev.quran.Notif;

import android.content.Context;
import android.text.Html;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.dialog.DialogMushaf;
import java.util.Random;

/* loaded from: classes.dex */
public class NotifContentHelper {
    static String anSpanAYA(String[] strArr, int i) {
        return Html.fromHtml(strArr[i]).toString();
    }

    private static int getRandomInt(int i) {
        return new Random().nextInt(i);
    }

    private static String getQuranRes(Context context) {
        int[] intArray = context.getResources().getIntArray(R.array.kol_ayatov);
        int suraNumber = getRandomInt(113) + 1;
        return suraNumber + "," + getRandomInt(intArray[suraNumber - 1] - 1);
    }

    public static int[] getRandomQuranNums(Context context) {
        int[] intArray = context.getResources().getIntArray(R.array.kol_ayatov);
        int randomInt = getRandomInt(113) + 1;
        return new int[]{randomInt, getRandomInt(intArray[randomInt - 1] - 1)};
    }

    public static String[] make_link_Quran_Random(Context context) {
        return getAyaFromLink(context, getQuranRes(context));
    }

    public static String getOneAyaPerevod(Context context, int i, int i2) {
        return anSpanAYA(KoranResInst.getInstance(context).getTextByNameKey(context.getSharedPreferences(context.getPackageName() + "_preferences", 0).getString("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key), i), i2);
    }

    public static String[] getAyaFromLink(Context context, String str) {
        int indexOf = str.indexOf(",");
        int intValue = Integer.valueOf(str.substring(0, indexOf)).intValue();
        int parseInt = Integer.parseInt(str.substring(indexOf + 1));
        return new String[]{getOneAyaPerevod(context, intValue, parseInt), String.valueOf(intValue), String.valueOf(parseInt)};
    }
}
