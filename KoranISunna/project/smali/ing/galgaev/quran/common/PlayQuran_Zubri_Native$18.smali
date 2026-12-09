.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 2078
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 2081
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    add-int/lit8 p2, p3, 0x1

    invoke-static {p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$3002(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I

    const/4 p1, 0x5

    if-ne p3, p1, :cond_0

    .line 2083
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    const p4, 0x1869f

    invoke-static {p2, p4}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$3002(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I

    :cond_0
    const/4 p2, 0x0

    const/4 p4, 0x1

    if-ne p3, p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 2086
    :goto_0
    iget-object p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget p3, p3, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    if-ne p3, p4, :cond_2

    goto :goto_1

    :cond_2
    const/4 p4, 0x0

    :goto_1
    and-int/2addr p1, p4

    if-eqz p1, :cond_3

    .line 2087
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p3}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/content/Context;

    move-result-object p3

    const/16 p4, 0x11

    const-string p5, "\u0420\u0435\u0436\u0438\u043c \u043f\u043e\u0432\u0442\u043e\u0440\u0435\u043d\u0438\u044f - \u0431\u0435\u0437 \"\u0411\u0435\u0441\u043a\u043e\u043d\u0435\u0447\u043d\u043e\u0441\u0442\u0438\""

    invoke-direct {p1, p3, p5, p4, p2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 2089
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantity:Landroid/widget/Spinner;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_3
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
