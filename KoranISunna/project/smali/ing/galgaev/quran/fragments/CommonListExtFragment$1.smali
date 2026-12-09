.class Ling/galgaev/quran/fragments/CommonListExtFragment$1;
.super Ljava/lang/Object;
.source "CommonListExtFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnGroupClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/CommonListExtFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/CommonListExtFragment;)V
    .locals 0

    .line 100
    iput-object p1, p0, Ling/galgaev/quran/fragments/CommonListExtFragment$1;->this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupClick(Landroid/widget/ExpandableListView;Landroid/view/View;IJ)Z
    .locals 0

    .line 104
    iget-object p1, p0, Ling/galgaev/quran/fragments/CommonListExtFragment$1;->this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;

    iget-object p1, p1, Ling/galgaev/quran/fragments/CommonListExtFragment;->adapter:Ling/galgaev/quran/adapters/CommontListExpAdapter;

    invoke-virtual {p1, p3}, Ling/galgaev/quran/adapters/CommontListExpAdapter;->getChildrenCount(I)I

    move-result p1

    const/4 p2, 0x0

    const/4 p4, 0x1

    if-ne p1, p4, :cond_0

    .line 108
    iget-object p1, p0, Ling/galgaev/quran/fragments/CommonListExtFragment$1;->this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-static {p1, p3, p2}, Ling/galgaev/quran/fragments/CommonListExtFragment;->access$000(Ling/galgaev/quran/fragments/CommonListExtFragment;II)V

    return p4

    :cond_0
    return p2
.end method
