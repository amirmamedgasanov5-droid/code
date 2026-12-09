.class Ling/galgaev/quran/fragments/KrepostGridFragment$2;
.super Ljava/lang/Object;
.source "KrepostGridFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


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

    .line 73
    iput-object p1, p0, Ling/galgaev/quran/fragments/KrepostGridFragment$2;->this$0:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 76
    iget-object p1, p0, Ling/galgaev/quran/fragments/KrepostGridFragment$2;->this$0:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/fragments/KrepostGridFragment;->showToast(Landroid/view/View;I)V

    const/4 p1, 0x1

    return p1
.end method
