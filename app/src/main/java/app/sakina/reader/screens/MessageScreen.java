package app.sakina.reader.screens;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.graphics.Typeface;
import android.os.AsyncTask;
import android.os.Bundle;
import android.text.Html;
import android.text.method.LinkMovementMethod;
import android.view.Display;
import android.view.WindowManager;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.fragments.FocusReadingListFragment;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.services.RecitationService;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.Arrays;

public class MessageScreen extends FragmentActivity {
    private static final String AVALABLE_TAFSIR = "<br/>Для аудио тафсира 2014г. доступны Суры:<br/>1 - <b>5</b>, 12, <b>15</b> - 114";
    static final String MESSAGE = "pref_Message";
    private static final String SWITCH_TAFSIR = "Переключаю аудио тафсир на 2010г.<br/>Для версии 2014г. Суры:<br/>1 - <b>5</b>, 12, <b>15</b> - 114";
    static final String THIS_CHTEC = "<br/><br/>Для данного цтеца Суры:<br/><br/>";
    TextView poslanie;
    SharedPreferences sPref;
    private final String NICE_READ_WARNING = "Красивое чтение часто не соотвествует правилам таджвида, не заучивайте Коран за таким чтением!!!<br/><br/>В Аятах описывающих Ад или Рай видеоряд Отключен, дабы не вызывать ложные ассоциации.<br/><br/>Рай лучше, чем можно представить, а Ад страшнее!<br/><br/>Если вы связываете Коран с образами видеоряда, не включайте видеоряд.";
    float hightHorizont = 0.8f;
    float widthHorizont = 0.5f;
    float hightVertical = 0.5f;
    float widthVertical = 0.8f;

    private String getHelloMsg() {
        return "<br/> اَلسَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللهِ وَبَرَكَاتُهُ<br/><br/>По воле Аллаха:<br/><br/><br/><a href=\"https://youtu.be/RJDaz5tyVCc\">Что нового?! Жмите сюда!</a>.<br/><br/><br/>Для аудио тафсира 2014г. доступны Суры:<br/>1 - <b>5</b>, 12, <b>15</b> - 114";
    }

    @Override
    protected void onCreate(Bundle bundle) {
        String helloMsg;
        super.onCreate(bundle);
        activityWindowParams();
        setContentView(R.layout.message);
        String stringExtra = getIntent().getStringExtra(RecitationService.CHTEC_NONE_NAME);
        boolean booleanExtra = getIntent().getBooleanExtra(FocusReadingListFragment.NICE_READ_FRAG, false);
        this.sPref = getSharedPreferences(MESSAGE, 0);
        this.poslanie = (TextView) findViewById(R.id.tvMessage);
        this.poslanie.setTypeface(Typeface.createFromAsset(getAssets(), SettingsFonts.RU_FONT_15));
        this.poslanie.setMovementMethod(LinkMovementMethod.getInstance());
        if (booleanExtra) {
            helloMsg = "Красивое чтение часто не соотвествует правилам таджвида, не заучивайте Коран за таким чтением!!!<br/><br/>В Аятах описывающих Ад или Рай видеоряд Отключен, дабы не вызывать ложные ассоциации.<br/><br/>Рай лучше, чем можно представить, а Ад страшнее!<br/><br/>Если вы связываете Коран с образами видеоряда, не включайте видеоряд.";
        } else if (stringExtra != null) {
            helloMsg = getMsgChtecNotReady(this, stringExtra, "Смените Чтеца.");
        } else {
            helloMsg = getHelloMsg();
        }
        this.poslanie.setText(Html.fromHtml(helloMsg));
    }

    public static String getMsgChtecNotReady(Context context, String str, String str2) {
        AppLog.d(BookmarksDb.LOG_TAG, "myLogs ---------------------" + str);
        if (str.equals(AudioDialogActivity.TEXT_TRANS_TAFSIR_NEW)) {
            return SWITCH_TAFSIR;
        }
        int indexOf = Arrays.asList(context.getResources().getStringArray(R.array.chteci_incomplete_value_bezinterval)).indexOf(str);
        try {
            return str2 + THIS_CHTEC + context.getResources().getStringArray(R.array.chteci_incomplete_surs_bezint_msg)[indexOf];
        } catch (ArrayIndexOutOfBoundsException e) {
            e.printStackTrace();
            return "Файл потерян!<br/>" + str;
        }
    }

    private void activityWindowParams() {
        int i;
        float f;
        float f2;
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        int i2 = point.x;
        int i3 = point.y;
        requestWindowFeature(8);
        getWindow().setFlags(2, 2);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        if (isLandScape()) {
            i = (int) (i3 * this.hightHorizont);
            f = i2;
            f2 = this.widthHorizont;
        } else {
            i = (int) (i3 * this.hightVertical);
            f = i2;
            f2 = this.widthVertical;
        }
        attributes.height = i;
        attributes.width = (int) (f * f2);
        attributes.alpha = 1.0f;
        attributes.dimAmount = 0.4f;
        getWindow().setAttributes(attributes);
        setFinishOnTouchOutside(true);
    }

    public boolean isLandScape() {
        int rotation = ((WindowManager) getSystemService("window")).getDefaultDisplay().getRotation();
        return rotation == 1 || rotation == 3;
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
    }

    @Override
    protected void onPause() {
        super.onPause();
    }

    @Override
    protected void onResume() {
        super.onResume();
    }

    @Override
    protected void onStart() {
        super.onStart();
    }

    @Override
    protected void onStop() {
        super.onStop();
    }

    @Override
    public void onBackPressed() {
        super.onBackPressed();
    }

    private class TextReadTask extends AsyncTask<Void, Void, Void> {
        boolean firstLine = true;
        String mesVersion;
        String textResult;

        private TextReadTask() {
            this.mesVersion = MessageScreen.this.sPref.getString("ver", "0.0");
        }

        @Override
        public Void doInBackground(Void... voidArr) {
            try {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new URL("https://drive.google.com/uc?export=download&confirm=no_antivirus&id=0BztKybeqP5F-dklCaGpEYmdQNnM").openStream()));
                String str = "";
                while (true) {
                    String readLine = bufferedReader.readLine();
                    if (readLine != null) {
                        if (this.firstLine) {
                            if (this.mesVersion.equals(readLine.toString())) {
                                AppLog.d(BookmarksDb.LOG_TAG, "Версии Сообщения одинаковые - " + this.mesVersion);
                                bufferedReader.close();
                                return null;
                            }
                            AppLog.d(BookmarksDb.LOG_TAG, "Версии Сообщения Разные");
                            SharedPreferences.Editor edit = MessageScreen.this.sPref.edit();
                            edit.putString("ver", readLine);
                            edit.apply();
                            this.firstLine = false;
                        } else {
                            str = str + readLine;
                            AppLog.d(BookmarksDb.LOG_TAG, "stringText*** " + str.toString());
                        }
                    } else {
                        bufferedReader.close();
                        this.textResult = str;
                        break;
                    }
                }
            } catch (MalformedURLException e) {
                e.printStackTrace();
            } catch (IOException e2) {
                e2.printStackTrace();
            }
            return null;
        }

        @Override
        public void onPostExecute(Void r3) {
            AppLog.d(BookmarksDb.LOG_TAG, "onPostExecute - - - " + this.textResult);
            String str = this.textResult;
            if (str != null && str.indexOf("google") == -1) {
                MessageScreen.this.poslanie.setText(Html.fromHtml(this.textResult));
            }
            super.onPostExecute(r3);
        }
    }
}
