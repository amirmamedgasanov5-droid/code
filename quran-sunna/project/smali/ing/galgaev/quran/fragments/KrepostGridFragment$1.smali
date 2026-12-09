.class Ling/galgaev/quran/fragments/KrepostGridFragment$1;
.super Ljava/lang/Object;
.source "KrepostGridFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/KrepostGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/KrepostGridFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/KrepostGridFragment;)V
    .locals 0

    .line 59
    iput-object p1, p0, Ling/galgaev/quran/fragments/KrepostGridFragment$1;->this$0:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 65
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 66
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment$1;->this$0:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/fragments/KrepostGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-class p4, Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 67
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment$1;->this$0:Ling/galgaev/quran/fragments/KrepostGridFragment;

    iget-object p2, p2, Ling/galgaev/quran/fragments/KrepostGridFragment;->pageOpenCorector:[I

    sget-object p4, Ling/galgaev/quran/adapters/KrepostImageAdapter;->PIC_TITLES:[I

    mul-int/lit8 p3, p3, 0x2

    aget p3, p4, p3

    add-int/lit8 p3, p3, -0x1

    aget p2, p2, p3

    const-string p3, "page"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 68
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment$1;->this$0:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/fragments/KrepostGridFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
