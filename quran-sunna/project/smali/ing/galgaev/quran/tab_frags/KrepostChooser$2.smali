.class Ling/galgaev/quran/tab_frags/KrepostChooser$2;
.super Ljava/lang/Object;
.source "KrepostChooser.java"

# interfaces
.implements Landroidx/appcompat/widget/SearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/tab_frags/KrepostChooser;->onPrepareOptionsMenu(Landroid/view/Menu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;


# direct methods
.method constructor <init>(Ling/galgaev/quran/tab_frags/KrepostChooser;)V
    .locals 0

    .line 342
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser$2;->this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 1

    .line 352
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser$2;->this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-static {v0, p1}, Ling/galgaev/quran/tab_frags/KrepostChooser;->access$200(Ling/galgaev/quran/tab_frags/KrepostChooser;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
