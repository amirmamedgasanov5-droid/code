.class public Ling/galgaev/quran/adapters/colorSpinnerAdapter;
.super Landroid/widget/ArrayAdapter;
.source "colorSpinnerAdapter.java"


# static fields
.field public static flag:Z = false


# instance fields
.field private context:Landroid/content/Context;

.field private objects:[Ljava/lang/String;

.field private textViewResourceId:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I[Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 19
    iput-object p1, p0, Ling/galgaev/quran/adapters/colorSpinnerAdapter;->context:Landroid/content/Context;

    .line 20
    iput p2, p0, Ling/galgaev/quran/adapters/colorSpinnerAdapter;->textViewResourceId:I

    .line 21
    iput-object p3, p0, Ling/galgaev/quran/adapters/colorSpinnerAdapter;->objects:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p2, :cond_0

    .line 26
    iget-object p2, p0, Ling/galgaev/quran/adapters/colorSpinnerAdapter;->context:Landroid/content/Context;

    iget p3, p0, Ling/galgaev/quran/adapters/colorSpinnerAdapter;->textViewResourceId:I

    const/4 v0, 0x0

    invoke-static {p2, p3, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 28
    :cond_0
    move-object p3, p2

    check-cast p3, Landroid/widget/TextView;

    .line 30
    sget-boolean v0, Ling/galgaev/quran/adapters/colorSpinnerAdapter;->flag:Z

    if-eqz v0, :cond_1

    .line 32
    iget-object v0, p0, Ling/galgaev/quran/adapters/colorSpinnerAdapter;->objects:[Ljava/lang/String;

    aget-object p1, v0, p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    const-string p1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0446\u0432\u0435\u0442"

    .line 35
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xff0100

    .line 36
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    return-object p2
.end method
