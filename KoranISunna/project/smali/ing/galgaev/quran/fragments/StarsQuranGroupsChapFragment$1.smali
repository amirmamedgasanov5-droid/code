.class Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$1;
.super Ljava/lang/Object;
.source "StarsQuranGroupsChapFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->HeaderForELV(Landroid/view/LayoutInflater;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V
    .locals 0

    .line 120
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$1;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 124
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 125
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$1;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 126
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$1;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "lastSura"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v2, "nomerSuri"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 127
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$1;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "lastAya"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "nomerAya"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 128
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$1;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
