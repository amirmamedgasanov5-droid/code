.class Ling/galgaev/quran/activity/Hadis_Navavi_Activity$4;
.super Ljava/lang/Object;
.source "Hadis_Navavi_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playetPanel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Hadis_Navavi_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V
    .locals 0

    .line 201
    iput-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$4;->this$0:Ling/galgaev/quran/activity/Hadis_Navavi_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 205
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$4;->this$0:Ling/galgaev/quran/activity/Hadis_Navavi_Activity;

    const-class v1, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "PLAYER_DO"

    const-string v1, "repeat"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 206
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$4;->this$0:Ling/galgaev/quran/activity/Hadis_Navavi_Activity;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method
