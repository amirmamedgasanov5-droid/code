.class Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$4;
.super Ljava/lang/Object;
.source "HadisiNavaviFragment.java"

# interfaces
.implements Landroidx/appcompat/widget/SearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;)V
    .locals 0

    .line 229
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$4;->this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 1

    .line 238
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$4;->this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-static {v0, p1}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->access$200(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
