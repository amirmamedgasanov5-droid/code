.class Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;
.super Ljava/lang/Object;
.source "StarsQuranGroupsChapFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

.field final synthetic val$progr:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 288
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    iput-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;->val$progr:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 292
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addDuas()V

    .line 294
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4$1;

    invoke-direct {v2, p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4$1;-><init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
