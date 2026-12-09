package app.sakina.reader;

import android.app.Activity;
import android.content.Intent;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33, application = ReaderApp.class)
public class LaunchTest {
    @Test(timeout = 25000)
    public void t0() { String r = go("app.sakina.reader.HomeActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t1() { String r = go("app.sakina.reader.ImmersiveScreen"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t2() { String r = go("app.sakina.reader.MemorizeScreen"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t3() { String r = go("app.sakina.reader.MushafPageScreen"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t4() { String r = go("app.sakina.reader.ReminderWidgetSetupActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t5() { String r = go("app.sakina.reader.SurahListScreen"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t6() { String r = go("app.sakina.reader.TickerWidgetSetupActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t7() { String r = go("app.sakina.reader.dialogs.DialogSoundPWRFX"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t8() { String r = go("app.sakina.reader.network.DownloadBoxFragment"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t9() { String r = go("app.sakina.reader.screens.ArticlePageActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t10() { String r = go("app.sakina.reader.screens.AudioDialogActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t11() { String r = go("app.sakina.reader.screens.AyahGroupsActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t12() { String r = go("app.sakina.reader.screens.AzkarActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t13() { String r = go("app.sakina.reader.screens.AzkarAddDuaActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t14() { String r = go("app.sakina.reader.screens.AzkarUserContentActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t15() { String r = go("app.sakina.reader.screens.BookmarkDialogActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t16() { String r = go("app.sakina.reader.screens.BoxHostActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t17() { String r = go("app.sakina.reader.screens.BoxPagerActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t18() { String r = go("app.sakina.reader.screens.ColorChooserActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t19() { String r = go("app.sakina.reader.screens.ExtraPrefsActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t20() { String r = go("app.sakina.reader.screens.FileChooseSD"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t21() { String r = go("app.sakina.reader.screens.FileManager"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t22() { String r = go("app.sakina.reader.screens.FootnoteScreen"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t23() { String r = go("app.sakina.reader.screens.HadithPlayerActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t24() { String r = go("app.sakina.reader.screens.HelpVisual"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t25() { String r = go("app.sakina.reader.screens.HintScreen"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t26() { String r = go("app.sakina.reader.screens.JuzDetailsActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t27() { String r = go("app.sakina.reader.screens.MessageScreen"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t28() { String r = go("app.sakina.reader.screens.MiniBoxFragment"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t29() { String r = go("app.sakina.reader.screens.NamesActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t30() { String r = go("app.sakina.reader.screens.NamesQuizActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t31() { String r = go("app.sakina.reader.screens.NamesQuizEndActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t32() { String r = go("app.sakina.reader.screens.NamesQuizHomeActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t33() { String r = go("app.sakina.reader.screens.NawawiHadithActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t34() { String r = go("app.sakina.reader.screens.QuickBackgroundActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t35() { String r = go("app.sakina.reader.screens.QuickFontsActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t36() { String r = go("app.sakina.reader.screens.RecitationPrefsActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t37() { String r = go("app.sakina.reader.screens.ReminderAddOneActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t38() { String r = go("app.sakina.reader.screens.ReminderAllListActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t39() { String r = go("app.sakina.reader.screens.ScholarsSayingsActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t40() { String r = go("app.sakina.reader.screens.ShowOther"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t41() { String r = go("app.sakina.reader.screens.ShowOtherWords"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t42() { String r = go("app.sakina.reader.screens.SingleBoxFragment"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t43() { String r = go("app.sakina.reader.screens.TextPageActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t44() { String r = go("app.sakina.reader.screens.ThemeListActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t45() { String r = go("app.sakina.reader.screens.TitleBarHelper"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t46() { String r = go("app.sakina.reader.search.NewSearch"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t47() { String r = go("app.sakina.reader.search.QuranSearchAll"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t48() { String r = go("app.sakina.reader.settings.SettingsMain"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t49() { String r = go("app.sakina.reader.settings.SettingsSoundActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t50() { String r = go("com.google.android.gms.auth.api.signin.internal.SignInHubActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    @Test(timeout = 25000)
    public void t51() { String r = go("com.google.android.gms.common.api.GoogleApiActivity"); System.out.println("RES " + r); if (r.startsWith("FAIL")) org.junit.Assert.fail(r); }
    String go(String n) {
        try {
            Class<?> c = Class.forName(n);
            Intent i = new Intent(org.robolectric.RuntimeEnvironment.getApplication(), c);
            org.robolectric.android.controller.ActivityController<?> ac = Robolectric.buildActivity((Class<? extends Activity>) c, i);
            ac.setup();
            Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
            return "OK   " + n;
        } catch (Throwable e) {
            Throwable r = e; while (r.getCause() != null) r = r.getCause();
            StackTraceElement[] st = r.getStackTrace();
            return "FAIL " + n + " :: " + r + " @ " + (st.length > 0 ? st[0] : "");
        }
    }
}
