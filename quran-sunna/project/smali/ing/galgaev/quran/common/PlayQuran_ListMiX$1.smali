.class Ling/galgaev/quran/common/PlayQuran_ListMiX$1;
.super Ljava/lang/Object;
.source "PlayQuran_ListMiX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_ListMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 167
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 171
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 174
    :sswitch_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    const/4 v0, 0x6

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$000(Ling/galgaev/quran/common/PlayQuran_ListMiX;I)V

    goto :goto_0

    .line 190
    :sswitch_1
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 191
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const-class v1, Ling/galgaev/quran/activity/AudioDlg_Activity;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v0, "otKogoPrishel"

    const-string v1, "audio_nastr"

    .line 192
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 193
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 178
    :sswitch_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    const/4 v0, 0x7

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$000(Ling/galgaev/quran/common/PlayQuran_ListMiX;I)V

    goto :goto_0

    .line 182
    :sswitch_3
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$000(Ling/galgaev/quran/common/PlayQuran_ListMiX;I)V

    goto :goto_0

    .line 186
    :sswitch_4
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    const/4 v0, 0x5

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$000(Ling/galgaev/quran/common/PlayQuran_ListMiX;I)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f0901d4 -> :sswitch_4
        0x7f0901de -> :sswitch_3
        0x7f0901e0 -> :sswitch_2
        0x7f0901e8 -> :sswitch_1
        0x7f0901eb -> :sswitch_0
    .end sparse-switch
.end method
