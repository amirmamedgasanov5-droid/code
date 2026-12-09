.class Ling/galgaev/quran/common/PlayQuran_Zubri$31;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 2224
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$31;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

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

    const-string p1, "myLogs"

    const-string p2, " spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner  "

    .line 2227
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2231
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$31;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object p2, p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterValues:[I

    aget p2, p2, p3

    invoke-static {p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3302(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    const/4 p1, 0x1

    const/4 p2, 0x0

    const/4 p4, 0x5

    if-ne p3, p4, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 2233
    :goto_0
    iget-object p4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$31;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget p4, p4, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    if-ne p4, p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    and-int/2addr p1, p3

    if-eqz p1, :cond_2

    .line 2234
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$31;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p3}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;

    move-result-object p3

    const/16 p4, 0x11

    const-string p5, "\u0420\u0435\u0436\u0438\u043c \u043f\u043e\u0432\u0442\u043e\u0440\u0435\u043d\u0438\u044f - \u0431\u0435\u0437 \"\u0411\u0435\u0441\u043a\u043e\u043d\u0435\u0447\u043d\u043e\u0441\u0442\u0438\""

    invoke-direct {p1, p3, p5, p4, p2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 2236
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$31;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantity:Landroid/widget/Spinner;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_2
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
