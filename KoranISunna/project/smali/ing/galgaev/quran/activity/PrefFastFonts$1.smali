.class Ling/galgaev/quran/activity/PrefFastFonts$1;
.super Ljava/lang/Object;
.source "PrefFastFonts.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/PrefFastFonts;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/PrefFastFonts;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/PrefFastFonts;)V
    .locals 0

    .line 165
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4

    add-int/lit8 p2, p2, 0x5

    .line 171
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object p1, p1, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextLineSpace:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u041c\u0435\u0436\u0441\u0442\u0440\u043e\u0447\u043d\u044b\u0439 \u0438\u043d\u0442\u0435\u0440\u0432\u0430\u043b "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-float v0, p2

    float-to-double v0, v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " valueFontInterval "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p3, " size "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "myLogs"

    invoke-static {p3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iput p2, p1, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontInterval:I

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 186
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object p1, p1, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 187
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->radioArabic:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 188
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontInterval:I

    const-string v1, "sizeInterval_arab"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 190
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->radioPerevod:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 191
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontInterval:I

    const-string v1, "sizeInterval_Perevod"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 193
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->radioTrans:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 194
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$1;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontInterval:I

    const-string v1, "sizeInterval_Tafsir"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 195
    :cond_2
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
