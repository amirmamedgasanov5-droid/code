.class Ling/galgaev/quran/activity/PrefFastFonts$2;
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

    .line 208
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 213
    iget-object p3, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object p3, p3, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextSize:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0420\u0430\u0437\u043c\u0435\u0440 \u0442\u0435\u043a\u0441\u0442\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 p2, p2, 0xa

    .line 216
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iput p2, p1, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontSize:I

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 228
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object p1, p1, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 229
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->radioArabic:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontSize:I

    const-string v1, "sizeFont_arab"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 232
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->radioPerevod:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 233
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontSize:I

    const-string v1, "sizeFont_Perevod"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 235
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->radioTrans:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 236
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$2;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontSize:I

    const-string v1, "sizeFont_Tafsir"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 238
    :cond_2
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
