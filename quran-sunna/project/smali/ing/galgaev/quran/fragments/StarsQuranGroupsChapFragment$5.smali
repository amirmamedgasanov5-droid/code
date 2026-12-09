.class Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;
.super Ljava/lang/Object;
.source "StarsQuranGroupsChapFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->showAlert_Dialog(Ling/galgaev/quran/objects/Stars_Group;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

.field final synthetic val$grup:Ling/galgaev/quran/objects/Stars_Group;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;Ling/galgaev/quran/objects/Stars_Group;)V
    .locals 0

    .line 465
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    iput-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;->val$grup:Ling/galgaev/quran/objects/Stars_Group;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 468
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;->val$grup:Ling/galgaev/quran/objects/Stars_Group;

    if-nez p1, :cond_0

    .line 472
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string p2, "GBookmarks.vai"

    invoke-static {p1, p2}, Ling/galgaev/quran/iodata/DB_ImExport;->importDB(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 475
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    iget-object p1, p1, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;->val$grup:Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {p1, p2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->removeOneTag_andAllChilds(Ling/galgaev/quran/objects/Stars_Group;)V

    .line 477
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-static {p1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->access$000(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    .line 478
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-static {p1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->access$100(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    return-void
.end method
