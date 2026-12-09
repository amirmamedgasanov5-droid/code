.class Ling/galgaev/quran/common/RU_TTS$1;
.super Ljava/lang/Object;
.source "RU_TTS.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/RU_TTS;->start_TTS()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/RU_TTS;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/RU_TTS;)V
    .locals 0

    .line 73
    iput-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInit(I)V
    .locals 3

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 77
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    invoke-static {p1}, Ling/galgaev/quran/common/RU_TTS;->access$000(Ling/galgaev/quran/common/RU_TTS;)Landroid/speech/tts/TextToSpeech;

    move-result-object p1

    new-instance v1, Ljava/util/Locale;

    const-string v2, "ru"

    invoke-direct {v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/speech/tts/TextToSpeech;->isLanguageAvailable(Ljava/util/Locale;)I

    move-result p1

    const-string v1, "myLogs"

    if-nez p1, :cond_0

    const-string p1, "TTS_Google Google \u0420\u0443\u0441\u0441\u043a\u0438\u0439 \u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d "

    .line 78
    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    invoke-static {p1}, Ling/galgaev/quran/common/RU_TTS;->access$000(Ling/galgaev/quran/common/RU_TTS;)Landroid/speech/tts/TextToSpeech;

    move-result-object p1

    new-instance v1, Ljava/util/Locale;

    invoke-direct {v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    goto :goto_0

    :cond_0
    const-string p1, "TTS_Google Google \u0420\u0443\u0441\u0441\u043a\u0438\u0439 \u041d\u0415 \u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d "

    .line 82
    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    invoke-static {p1}, Ling/galgaev/quran/common/RU_TTS;->access$000(Ling/galgaev/quran/common/RU_TTS;)Landroid/speech/tts/TextToSpeech;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 85
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    invoke-static {p1}, Ling/galgaev/quran/common/RU_TTS;->access$000(Ling/galgaev/quran/common/RU_TTS;)Landroid/speech/tts/TextToSpeech;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I

    .line 86
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    invoke-static {p1}, Ling/galgaev/quran/common/RU_TTS;->access$000(Ling/galgaev/quran/common/RU_TTS;)Landroid/speech/tts/TextToSpeech;

    move-result-object p1

    const v1, 0x3f666666    # 0.9f

    invoke-virtual {p1, v1}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 87
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    invoke-static {p1, v0}, Ling/galgaev/quran/common/RU_TTS;->access$102(Ling/galgaev/quran/common/RU_TTS;Z)Z

    goto :goto_1

    :cond_1
    const/4 v1, -0x1

    if-ne p1, v1, :cond_2

    .line 89
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    iget-object p1, p1, Ling/galgaev/quran/common/RU_TTS;->ctx:Landroid/content/Context;

    const-string v1, "\u043e\u0448\u0438\u0431\u043a\u0430"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 90
    iget-object p1, p0, Ling/galgaev/quran/common/RU_TTS$1;->this$0:Ling/galgaev/quran/common/RU_TTS;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/RU_TTS;->access$102(Ling/galgaev/quran/common/RU_TTS;Z)Z

    :cond_2
    :goto_1
    return-void
.end method
