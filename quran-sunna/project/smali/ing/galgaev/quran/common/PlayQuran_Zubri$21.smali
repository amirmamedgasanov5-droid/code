.class Ling/galgaev/quran/common/PlayQuran_Zubri$21;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 1839
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1844
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onClick posAya: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1846
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2100(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_5

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    .line 1853
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$700(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1854
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2700(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 1855
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1400(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 1861
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v0

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1900(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V

    .line 1863
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1600(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 1864
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2800(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    goto/16 :goto_0

    .line 1883
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1802(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    .line 1885
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    const/4 v3, 0x0

    const/16 v4, 0x11

    if-ne p1, v2, :cond_3

    .line 1886
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u0410\u044f\u0442"

    invoke-direct {p1, v0, v1, v4, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    goto :goto_0

    .line 1888
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3100(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_4

    .line 1896
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2600(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 1899
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1802(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    .line 1900
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "first Bottom  Play posAya: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1901
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2500(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V

    .line 1903
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2800(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    goto :goto_0

    .line 1906
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stateStop()V

    .line 1907
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u043e"

    invoke-direct {p1, v0, v1, v4, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    goto :goto_0

    .line 1871
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2900(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 1874
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$21;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3000(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    :goto_0
    return-void
.end method
