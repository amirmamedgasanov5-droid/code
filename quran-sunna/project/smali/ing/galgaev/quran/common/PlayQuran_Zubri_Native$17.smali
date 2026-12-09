.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 1991
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1997
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 2016
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2900(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 2018
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->modeTitle:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/lang/String;)V

    goto :goto_0

    .line 2001
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2500(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 2003
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->modeTitle:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/lang/String;)V

    goto :goto_0

    .line 2008
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2700(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 2009
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2800(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 2011
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->modeTitle:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/lang/String;)V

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
