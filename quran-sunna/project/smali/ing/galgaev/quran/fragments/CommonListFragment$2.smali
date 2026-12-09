.class Ling/galgaev/quran/fragments/CommonListFragment$2;
.super Ljava/lang/Object;
.source "CommonListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/CommonListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/CommonListFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/CommonListFragment;)V
    .locals 0

    .line 133
    iput-object p1, p0, Ling/galgaev/quran/fragments/CommonListFragment$2;->this$0:Ling/galgaev/quran/fragments/CommonListFragment;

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

    const/4 p1, 0x1

    return p1
.end method
