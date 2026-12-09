.class Ling/galgaev/quran/activity/PrefFastFonts$6;
.super Ljava/lang/Object;
.source "PrefFastFonts.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/PrefFastFonts;->setSpinnerFontsUI()V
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

    .line 458
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$6;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 463
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u0441\u0440\u0430\u0431\u043e\u0442\u0430\u043b spinner FONT onItemSelected "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p4, "myLogs"

    invoke-static {p4, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 465
    invoke-virtual {p1, p2}, Landroid/widget/AdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/high16 p5, 0x41900000    # 18.0f

    .line 468
    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 474
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$6;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {p1}, Ling/galgaev/quran/activity/PrefFastFonts;->access$300(Ling/galgaev/quran/activity/PrefFastFonts;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 475
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$6;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object p1, p1, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p5, ".ttf"

    if-nez p3, :cond_1

    .line 477
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$6;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {v0}, Ling/galgaev/quran/activity/PrefFastFonts;->access$400(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 479
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$6;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {v0}, Ling/galgaev/quran/activity/PrefFastFonts;->access$400(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts$6;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {v2}, Ling/galgaev/quran/activity/PrefFastFonts;->access$500(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 480
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 481
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "FONT "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$6;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {v0}, Ling/galgaev/quran/activity/PrefFastFonts;->access$500(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$6;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {p1, p2}, Ling/galgaev/quran/activity/PrefFastFonts;->access$302(Ling/galgaev/quran/activity/PrefFastFonts;Z)Z

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
