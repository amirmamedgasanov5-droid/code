.class Ling/galgaev/quran/fragments/ShirkFragment$2;
.super Ljava/lang/Object;
.source "ShirkFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/ShirkFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/ShirkFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/ShirkFragment;)V
    .locals 0

    .line 60
    iput-object p1, p0, Ling/galgaev/quran/fragments/ShirkFragment$2;->this$0:Ling/galgaev/quran/fragments/ShirkFragment;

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

    .line 67
    iget-object p1, p0, Ling/galgaev/quran/fragments/ShirkFragment$2;->this$0:Ling/galgaev/quran/fragments/ShirkFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/fragments/ShirkFragment;->getListView()Landroid/widget/ListView;

    move-result-object p2

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/fragments/ShirkFragment;->showToast(Landroid/view/View;I)V

    const/4 p1, 0x1

    return p1
.end method
