.class public Ling/galgaev/quran/common/RU_TTS;
.super Ljava/lang/Object;
.source "RU_TTS.java"


# static fields
.field public static final PREF_KEY_TTS_VER:Ljava/lang/String; = "TTS_ver"

.field static final SALAVAT:Ljava/lang/String; = "(\u0441\u0430\u0301\u043b\u043b\u044f \u041b\u043b\u0430\u0301\u0445\u0443 \u2018\u0430\u043b\u0435\u0301\u0439\u0445\u0438 \u0432\u0430 \u0441\u0430\u0301\u043b\u043b\u044f\u043c)"

.field static final SALAVAT_RU:Ljava/lang/String; = "\u0434\u0430 \u0431\u043b\u0430\u0433\u043e\u0441\u043b\u043e\u0432\u0438\u0442 \u0435\u0433\u043e \u0410\u043b\u043b\u0430\u0445 \u0438 \u043f\u0440\u0438\u0432\u0435\u0442\u0441\u0442\u0432\u0443\u0435\u0442, "


# instance fields
.field private TTS_Google:Landroid/speech/tts/TextToSpeech;

.field ctx:Landroid/content/Context;

.field private isEnabledGoogleTTS:Z

.field private isYandexTTS:Z

.field private sPref:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Ling/galgaev/quran/common/RU_TTS;->sPref:Landroid/content/SharedPreferences;

    .line 34
    iput-object p1, p0, Ling/galgaev/quran/common/RU_TTS;->ctx:Landroid/content/Context;

    const/4 v0, 0x0

    .line 35
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/RU_TTS;->sPref:Landroid/content/SharedPreferences;

    .line 36
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS;->sPref:Landroid/content/SharedPreferences;

    const-string p2, "TTS_ver"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/common/RU_TTS;->isYandexTTS:Z

    .line 37
    invoke-direct {p0}, Ling/galgaev/quran/common/RU_TTS;->start_TTS()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/RU_TTS;)Landroid/speech/tts/TextToSpeech;
    .locals 0

    .line 17
    iget-object p0, p0, Ling/galgaev/quran/common/RU_TTS;->TTS_Google:Landroid/speech/tts/TextToSpeech;

    return-object p0
.end method

.method static synthetic access$102(Ling/galgaev/quran/common/RU_TTS;Z)Z
    .locals 0

    .line 17
    iput-boolean p1, p0, Ling/galgaev/quran/common/RU_TTS;->isEnabledGoogleTTS:Z

    return p1
.end method

.method private start_TTS()V
    .locals 3

    .line 73
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    iget-object v1, p0, Ling/galgaev/quran/common/RU_TTS;->ctx:Landroid/content/Context;

    new-instance v2, Ling/galgaev/quran/common/RU_TTS$1;

    invoke-direct {v2, p0}, Ling/galgaev/quran/common/RU_TTS$1;-><init>(Ling/galgaev/quran/common/RU_TTS;)V

    invoke-direct {v0, v1, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Ling/galgaev/quran/common/RU_TTS;->TTS_Google:Landroid/speech/tts/TextToSpeech;

    return-void
.end method

.method private ttsGreater21(Ljava/lang/String;)V
    .locals 3

    .line 135
    iget-object v0, p0, Ling/galgaev/quran/common/RU_TTS;->TTS_Google:Landroid/speech/tts/TextToSpeech;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/String;ILjava/util/HashMap;)I

    return-void
.end method

.method private ttsUnder20(Ljava/lang/String;)V
    .locals 3

    .line 125
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "utteranceId"

    .line 126
    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    iget-object v1, p0, Ling/galgaev/quran/common/RU_TTS;->TTS_Google:Landroid/speech/tts/TextToSpeech;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2, v0}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/String;ILjava/util/HashMap;)I

    return-void
.end method


# virtual methods
.method public isYandexTTS()Z
    .locals 1

    .line 41
    iget-boolean v0, p0, Ling/galgaev/quran/common/RU_TTS;->isYandexTTS:Z

    return v0
.end method

.method public kill_TTS()V
    .locals 1

    .line 145
    iget-object v0, p0, Ling/galgaev/quran/common/RU_TTS;->TTS_Google:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 147
    iget-object v0, p0, Ling/galgaev/quran/common/RU_TTS;->TTS_Google:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    :cond_0
    return-void
.end method

.method public reload()V
    .locals 0

    .line 139
    invoke-virtual {p0}, Ling/galgaev/quran/common/RU_TTS;->kill_TTS()V

    .line 140
    invoke-direct {p0}, Ling/galgaev/quran/common/RU_TTS;->start_TTS()V

    return-void
.end method

.method public speakGoogle(Ljava/lang/String;)V
    .locals 2

    .line 98
    iget-boolean v0, p0, Ling/galgaev/quran/common/RU_TTS;->isEnabledGoogleTTS:Z

    if-nez v0, :cond_0

    return-void

    .line 99
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1

    .line 100
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/RU_TTS;->ttsGreater21(Ljava/lang/String;)V

    goto :goto_0

    .line 102
    :cond_1
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/RU_TTS;->ttsUnder20(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public speech(Ljava/lang/String;I)V
    .locals 1

    .line 111
    iget-object p2, p0, Ling/galgaev/quran/common/RU_TTS;->TTS_Google:Landroid/speech/tts/TextToSpeech;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/speech/tts/TextToSpeech;->isSpeaking()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 112
    iget-object p2, p0, Ling/galgaev/quran/common/RU_TTS;->TTS_Google:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {p2}, Landroid/speech/tts/TextToSpeech;->stop()I

    :cond_0
    const-string p2, "[?!\\.\\;\\:\\n]"

    .line 115
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 117
    :goto_0
    array-length v0, p1

    if-ge p2, v0, :cond_1

    .line 118
    aget-object v0, p1, p2

    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/RU_TTS;->speakGoogle(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public switch_TTS()V
    .locals 3

    .line 46
    iget-boolean v0, p0, Ling/galgaev/quran/common/RU_TTS;->isYandexTTS:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Ling/galgaev/quran/common/RU_TTS;->isYandexTTS:Z

    .line 48
    iget-object v0, p0, Ling/galgaev/quran/common/RU_TTS;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v1, p0, Ling/galgaev/quran/common/RU_TTS;->isYandexTTS:Z

    const-string v2, "TTS_ver"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/common/RU_TTS;->ctx:Landroid/content/Context;

    iget-boolean v2, p0, Ling/galgaev/quran/common/RU_TTS;->isYandexTTS:Z

    if-eqz v2, :cond_0

    const-string v2, "\u0425\u043e\u0440\u043e\u0448\u0438\u0439 \u0420\u043e\u0431\u043e\u0447\u0442\u0435\u0446"

    goto :goto_0

    :cond_0
    const-string v2, "Bad RoboDic"

    :goto_0
    invoke-direct {v0, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
