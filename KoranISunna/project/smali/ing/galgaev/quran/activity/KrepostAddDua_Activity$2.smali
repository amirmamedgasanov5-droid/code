.class Ling/galgaev/quran/activity/KrepostAddDua_Activity$2;
.super Ljava/lang/Object;
.source "KrepostAddDua_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/KrepostAddDua_Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)V
    .locals 0

    .line 77
    iput-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity$2;->this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x0

    .line 80
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->newInstance(Ling/galgaev/quran/objects/ModelDua;)Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    move-result-object p1

    .line 81
    iget-object v0, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity$2;->this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;

    invoke-virtual {v0}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const-string v1, "DialogDuaAddingOne"

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method
