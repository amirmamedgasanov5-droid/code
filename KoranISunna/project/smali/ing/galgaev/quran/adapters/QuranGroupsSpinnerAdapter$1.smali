.class Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;
.super Ljava/lang/Object;
.source "QuranGroupsSpinnerAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->getCustomView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;)V
    .locals 0

    .line 85
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 89
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 93
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->access$300(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    invoke-static {v2}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->access$300(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "QuranG isFromView"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->access$400(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/GroupStarObj;

    invoke-virtual {v1, p2}, Ling/galgaev/quran/objects/GroupStarObj;->setSelected(Z)V

    .line 99
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    iget-object p2, p2, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->myClickListner:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    invoke-interface {p2, v0, p1}, Ling/galgaev/quran/intrface/MyAdapterClickListner;->simpleClick(ILandroid/view/View;)V

    :cond_0
    return-void
.end method
