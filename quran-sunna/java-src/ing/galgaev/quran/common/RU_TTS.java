package ing.galgaev.quran.common;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.speech.tts.TextToSpeech;
import android.widget.Toast;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.saview.VaiToast;
import java.util.HashMap;
import java.util.Locale;

/* loaded from: classes.dex */
public class RU_TTS {
    public static final String PREF_KEY_TTS_VER = "TTS_ver";
    static final String SALAVAT = "(са́лля Лла́ху ‘але́йхи ва са́ллям)";
    static final String SALAVAT_RU = "да благословит его Аллах и приветствует, ";
    private TextToSpeech TTS_Google;
    Context ctx;
    private boolean isEnabledGoogleTTS;
    private boolean isYandexTTS;
    private SharedPreferences sPref;

    public RU_TTS(Context context, String str) {
        this.sPref = null;
        this.ctx = context;
        this.sPref = context.getSharedPreferences(str, 0);
        this.isYandexTTS = this.sPref.getBoolean(PREF_KEY_TTS_VER, false);
        start_TTS();
    }

    public boolean isYandexTTS() {
        return this.isYandexTTS;
    }

    public void switch_TTS() {
        this.isYandexTTS = !this.isYandexTTS;
        this.sPref.edit().putBoolean(PREF_KEY_TTS_VER, this.isYandexTTS).apply();
        new VaiToast(this.ctx, this.isYandexTTS ? "Хороший Робочтец" : "Bad RoboDic");
    }

    private void start_TTS() {
        this.TTS_Google = new TextToSpeech(this.ctx, new TextToSpeech.OnInitListener() { // from class: ing.galgaev.quran.common.RU_TTS.1
            @Override // android.speech.tts.TextToSpeech.OnInitListener
            public void onInit(int i) {
                if (i != 0) {
                    if (i == -1) {
                        Toast.makeText(RU_TTS.this.ctx, "ошибка", 1).show();
                        RU_TTS.this.isEnabledGoogleTTS = false;
                        return;
                    }
                    return;
                }
                if (RU_TTS.this.TTS_Google.isLanguageAvailable(new Locale("ru")) == 0) {
                    Log.d(DB_GBookmarks.LOG_TAG, "TTS_Google Google Русский доступен ");
                    RU_TTS.this.TTS_Google.setLanguage(new Locale("ru"));
                } else {
                    Log.d(DB_GBookmarks.LOG_TAG, "TTS_Google Google Русский НЕ доступен ");
                    RU_TTS.this.TTS_Google.setLanguage(Locale.US);
                }
                RU_TTS.this.TTS_Google.setPitch(1.0f);
                RU_TTS.this.TTS_Google.setSpeechRate(0.9f);
                RU_TTS.this.isEnabledGoogleTTS = true;
            }
        });
    }

    public void speakGoogle(String str) {
        if (this.isEnabledGoogleTTS) {
            if (Build.VERSION.SDK_INT >= 21) {
                ttsGreater21(str);
            } else {
                ttsUnder20(str);
            }
        }
    }

    public void speech(String str, int i) {
        TextToSpeech textToSpeech = this.TTS_Google;
        if (textToSpeech != null && textToSpeech.isSpeaking()) {
            this.TTS_Google.stop();
        }
        for (String str2 : str.split("[?!\\.\\;\\:\\n]")) {
            speakGoogle(str2);
        }
    }

    private void ttsUnder20(String str) {
        HashMap<String, String> hashMap = new HashMap<>();
        hashMap.put("utteranceId", str);
        this.TTS_Google.speak(str, 1, hashMap);
    }

    private void ttsGreater21(String str) {
        this.TTS_Google.speak(str, 1, null);
    }

    public void reload() {
        kill_TTS();
        start_TTS();
    }

    public void kill_TTS() {
        TextToSpeech textToSpeech = this.TTS_Google;
        if (textToSpeech != null) {
            textToSpeech.stop();
            this.TTS_Google.shutdown();
        }
    }
}
