package app.sakina.reader.settings;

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
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.UtilsTime;

public class SettingsAbout extends PreferenceFragment {
    private int chetNazhatii;
    ListPreference listok;
    String mailText;
    String temaMail;
    String version;
    String TAG = BookmarksDb.LOG_TAG;
    private boolean handlerStarted = false;

    static /* synthetic */ int access$108(SettingsAbout menuF_About) {
        int i = menuF_About.chetNazhatii;
        menuF_About.chetNazhatii = i + 1;
        return i;
    }

    @Override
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
        findPreference.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                AppLog.d(SettingsAbout.this.TAG, "Нажали на  ");
                SettingsAbout.this.createListPreferenceDialog();
                return true;
            }
        });
        findPreference2.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SettingsAbout.access$108(SettingsAbout.this);
                AppLog.d(SettingsAbout.this.TAG, "Нажали раз  " + SettingsAbout.this.chetNazhatii);
                if (SettingsAbout.this.chetNazhatii >= 7) {
                    SettingsAbout.this.showHidenPrefFrag();
                    SettingsAbout.this.chetNazhatii = 0;
                }
                if (!SettingsAbout.this.handlerStarted) {
                    SettingsAbout.this.handlerStarted = true;
                    new Handler().postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            SettingsAbout.this.chetNazhatii = 0;
                            SettingsAbout.this.handlerStarted = false;
                        }
                    }, 2000L);
                }
                return true;
            }
        });
    }

    public void createListPreferenceDialog() {
        final String[] stringArray = getResources().getStringArray(R.array.mail_subjects);
        final String[] stringArray2 = getResources().getStringArray(R.array.mail_text);
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle("Тема письма");
        builder.setItems(stringArray, new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface dialogInterface, int i) {
                AppLog.d(SettingsAbout.this.TAG, "Clicked the AlertDialog" + stringArray[i]);
                SettingsAbout menuF_About = SettingsAbout.this;
                menuF_About.temaMail = stringArray[i];
                menuF_About.mailText = stringArray2[i];
                menuF_About.toMailMe();
            }
        });
        builder.create().show();
    }

    public void toMailMe() {
        Intent intent = new Intent("android.intent.action.SENDTO", Uri.fromParts("mailto", "", null));
        intent.putExtra("android.intent.extra.SUBJECT", this.temaMail);
        String str = Build.MANUFACTURER;
        String str2 = Build.MODEL;
        StringBuilder sb = new StringBuilder();
        sb.append("<p><b>Сакина, версия  " + this.version + "</b></p>");
        sb.append(str + UtilsTime.PROBEL + str2 + "</p>");
        sb.append(this.mailText);
        intent.putExtra("android.intent.extra.TEXT", Html.fromHtml(sb.toString()));
        startActivity(Intent.createChooser(intent, "Send email..."));
    }

    public void showHidenPrefFrag() {
        Intent intent = new Intent(getActivity(), (Class<?>) SettingsMain.class);
        intent.putExtra(":android:show_fragment", SettingsHidden.class.getName());
        intent.putExtra(":android:no_headers", true);
        getActivity().startActivity(intent);
    }
}
