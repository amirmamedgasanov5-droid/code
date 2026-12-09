package ing.galgaev.quran.menu;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import android.text.Html;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;

/* loaded from: classes.dex */
public class MenuF_About extends PreferenceFragment {
    private int chetNazhatii;
    ListPreference listok;
    String mailText;
    String temaMail;
    String version;
    String TAG = DB_GBookmarks.LOG_TAG;
    private boolean handlerStarted = false;

    static /* synthetic */ int access$108(MenuF_About menuF_About) {
        int i = menuF_About.chetNazhatii;
        menuF_About.chetNazhatii = i + 1;
        return i;
    }

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref7_about);
        try {
            this.version = getActivity().getPackageManager().getPackageInfo(getActivity().getPackageName(), 0).versionName;
        } catch (PackageManager.NameNotFoundException e) {
            this.version = "Версия не известна";
            e.printStackTrace();
        }
        Preference findPreference = findPreference("mail_to_me_buttom");
        Preference findPreference2 = findPreference("pref_version_buttom");
        findPreference2.setTitle("Версия " + this.version);
        findPreference.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_About.1
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                Log.d(MenuF_About.this.TAG, "Нажали на  ");
                MenuF_About.this.createListPreferenceDialog();
                return true;
            }
        });
        findPreference2.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_About.2
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                MenuF_About.access$108(MenuF_About.this);
                Log.d(MenuF_About.this.TAG, "Нажали раз  " + MenuF_About.this.chetNazhatii);
                if (MenuF_About.this.chetNazhatii >= 7) {
                    MenuF_About.this.showHidenPrefFrag();
                    MenuF_About.this.chetNazhatii = 0;
                }
                if (!MenuF_About.this.handlerStarted) {
                    MenuF_About.this.handlerStarted = true;
                    new Handler().postDelayed(new Runnable() { // from class: ing.galgaev.quran.menu.MenuF_About.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            MenuF_About.this.chetNazhatii = 0;
                            MenuF_About.this.handlerStarted = false;
                        }
                    }, 2000L);
                }
                return true;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createListPreferenceDialog() {
        final String[] stringArray = getResources().getStringArray(R.array.mail_subjects);
        final String[] stringArray2 = getResources().getStringArray(R.array.mail_text);
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle("Тема письма");
        builder.setItems(stringArray, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.menu.MenuF_About.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                Log.d(MenuF_About.this.TAG, "Clicked the AlertDialog" + stringArray[i]);
                MenuF_About menuF_About = MenuF_About.this;
                menuF_About.temaMail = stringArray[i];
                menuF_About.mailText = stringArray2[i];
                menuF_About.toMailMe();
            }
        });
        builder.create().show();
    }

    public void toMailMe() {
        Intent intent = new Intent("android.intent.action.SENDTO", Uri.fromParts("mailto", "al.vainah@gmail.com", null));
        intent.putExtra("android.intent.extra.SUBJECT", this.temaMail);
        String str = Build.MANUFACTURER;
        String str2 = Build.MODEL;
        StringBuilder sb = new StringBuilder();
        sb.append("<p><b>Коран - Тафсир версия  " + this.version + "</b></p>");
        sb.append(str + UtilsTime.PROBEL + str2 + "</p>");
        sb.append(this.mailText);
        intent.putExtra("android.intent.extra.TEXT", Html.fromHtml(sb.toString()));
        startActivity(Intent.createChooser(intent, "Send email..."));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showHidenPrefFrag() {
        Intent intent = new Intent(getActivity(), (Class<?>) MenuMAIN.class);
        intent.putExtra(":android:show_fragment", MenuF_Hidden.class.getName());
        intent.putExtra(":android:no_headers", true);
        getActivity().startActivity(intent);
    }
}
