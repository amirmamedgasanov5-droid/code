.class Ling/galgaev/quran/activity/Krepost_Activity$2;
.super Ljava/lang/Object;
.source "Krepost_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Krepost_Activity;->playerPanel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Krepost_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Krepost_Activity;)V
    .locals 0

    .line 329
    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$2;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 333
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$2;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    const-class v1, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "PLAYER_DO"

    const-string v1, "stop"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 334
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$2;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/activity/Krepost_Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 335
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$2;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/Krepost_Activity;->killPlayer()V

    .line 336
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$2;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {p1}, Ling/galgaev/quran/activity/Krepost_Activity;->access$500(Ling/galgaev/quran/activity/Krepost_Activity;)Landroid/widget/ImageView;

    move-result-object p1

    const v0, 0x7f0801ad

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method
