.class Ling/galgaev/quran/activity/PrefFastFonts$5;
.super Ljava/lang/Object;
.source "PrefFastFonts.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/PrefFastFonts;->setSpinnerColorsUI()V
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

    .line 399
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 404
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "=-=-=-= \u0441\u0440\u0430\u0431\u043e\u0442\u0430\u043b spinner  COLOR onItemSelected "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p4, "myLogs"

    invoke-static {p4, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 408
    invoke-virtual {p1, p2}, Landroid/widget/AdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    const v0, -0xcdcdce

    if-eqz p5, :cond_0

    .line 411
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0426\u0432\u0435\u0442 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {v2}, Ling/galgaev/quran/activity/PrefFastFonts;->access$100(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 413
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v1, v1, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {v2}, Ling/galgaev/quran/activity/PrefFastFonts;->access$000(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 414
    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 422
    :cond_0
    iget-object p5, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {p5}, Ling/galgaev/quran/activity/PrefFastFonts;->access$200(Ling/galgaev/quran/activity/PrefFastFonts;)Z

    move-result p5

    if-nez p5, :cond_1

    if-eqz p3, :cond_1

    .line 426
    iget-object p5, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object p5, p5, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p5

    .line 427
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {v1}, Ling/galgaev/quran/activity/PrefFastFonts;->access$000(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v2}, Ling/galgaev/quran/activity/PrefFastFonts;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v3, v3, Ling/galgaev/quran/activity/PrefFastFonts;->colors:[I

    aget v3, v3, p3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-interface {p5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 428
    invoke-interface {p5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 429
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "colors[position] "

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v1, v1, Ling/galgaev/quran/activity/PrefFastFonts;->colors:[I

    aget p3, v1, p3

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p4, p3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    invoke-virtual {p1, p2}, Landroid/widget/AdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p3, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object p3, p3, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    iget-object p4, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {p4}, Ling/galgaev/quran/activity/PrefFastFonts;->access$000(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 437
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$5;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {p1, p2}, Ling/galgaev/quran/activity/PrefFastFonts;->access$202(Ling/galgaev/quran/activity/PrefFastFonts;Z)Z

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
