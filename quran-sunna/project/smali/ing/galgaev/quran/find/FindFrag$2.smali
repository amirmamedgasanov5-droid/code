.class Ling/galgaev/quran/find/FindFrag$2;
.super Ljava/lang/Object;
.source "FindFrag.java"

# interfaces
.implements Landroidx/appcompat/widget/SearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/find/FindFrag;->onPrepareOptionsMenu(Landroid/view/Menu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/find/FindFrag;


# direct methods
.method constructor <init>(Ling/galgaev/quran/find/FindFrag;)V
    .locals 0

    .line 95
    iput-object p1, p0, Ling/galgaev/quran/find/FindFrag$2;->this$0:Ling/galgaev/quran/find/FindFrag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 1

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/find/FindFrag$2;->this$0:Ling/galgaev/quran/find/FindFrag;

    invoke-static {v0, p1}, Ling/galgaev/quran/find/FindFrag;->access$200(Ling/galgaev/quran/find/FindFrag;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
