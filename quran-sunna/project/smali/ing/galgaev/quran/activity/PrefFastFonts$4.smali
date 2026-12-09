.class Ling/galgaev/quran/activity/PrefFastFonts$4;
.super Landroid/widget/ArrayAdapter;
.source "PrefFastFonts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/PrefFastFonts;->setSpinnerColorsUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/PrefFastFonts;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/PrefFastFonts;Landroid/content/Context;I[Ljava/lang/String;)V
    .locals 0

    .line 351
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$4;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 354
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 355
    move-object p3, p2

    check-cast p3, Landroid/widget/TextView;

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "=-=-=-= \u0441\u0440\u0430\u0431\u043e\u0442\u0430\u043b spinner COLOR Adapter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 361
    new-instance p1, Ling/galgaev/quran/activity/PrefFastFonts$4$1;

    invoke-direct {p1, p0}, Ling/galgaev/quran/activity/PrefFastFonts$4$1;-><init>(Ling/galgaev/quran/activity/PrefFastFonts$4;)V

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 368
    invoke-virtual {p3}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p3, p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const p1, 0x7f08039f

    .line 370
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 373
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$4;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->colors:[I

    aget p1, v0, p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/4 p1, -0x1

    .line 374
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    return-object p2
.end method
