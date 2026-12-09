.class Ling/galgaev/quran/fragments/StarsQuranPageFragment$1;
.super Ljava/lang/Object;
.source "StarsQuranPageFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/StarsQuranPageFragment;->HeaderForELV(Landroid/view/LayoutInflater;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/StarsQuranPageFragment;)V
    .locals 0

    .line 85
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$1;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 89
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 90
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$1;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v0, "nomerPage"

    const/16 v1, 0x64

    .line 92
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 94
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$1;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
