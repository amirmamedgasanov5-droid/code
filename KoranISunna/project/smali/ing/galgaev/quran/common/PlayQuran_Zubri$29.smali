.class Ling/galgaev/quran/common/PlayQuran_Zubri$29;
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

    .line 2119
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$29;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2125
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 2144
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$29;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$4000(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 2146
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$29;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->modeTitle:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3700(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/String;)V

    goto :goto_0

    .line 2129
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$29;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3600(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 2131
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$29;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->modeTitle:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3700(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/String;)V

    goto :goto_0

    .line 2136
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$29;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3800(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 2137
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$29;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3900(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 2139
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$29;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->modeTitle:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3700(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/String;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0901d8
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
