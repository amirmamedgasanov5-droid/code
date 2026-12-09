.class Ling/galgaev/quran/menu/MenuF_Search$1;
.super Ljava/lang/Object;
.source "MenuF_Search.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_Search;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_Search;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_Search;)V
    .locals 0

    .line 34
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Search$1;->this$0:Ling/galgaev/quran/menu/MenuF_Search;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 2

    .line 36
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 37
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Search$1;->this$0:Ling/galgaev/quran/menu/MenuF_Search;

    invoke-virtual {v0}, Ling/galgaev/quran/menu/MenuF_Search;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/activity/Frag_One_Box;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v0, "otKogoPrishel"

    const-string v1, "QSearchAll_model"

    .line 38
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "fragShow"

    const-string v1, "fragSelectText"

    .line 39
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 40
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Search$1;->this$0:Ling/galgaev/quran/menu/MenuF_Search;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/menu/MenuF_Search;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method
