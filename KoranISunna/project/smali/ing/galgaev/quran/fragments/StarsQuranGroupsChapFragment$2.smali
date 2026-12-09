.class Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$2;
.super Ljava/lang/Object;
.source "StarsQuranGroupsChapFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;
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

    .line 136
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 143
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-virtual {p1, p3, p4}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->startGropsList(II)V

    const/4 p1, 0x0

    return p1
.end method
