.class Ling/galgaev/quran/tab_frags/HadisChooser$1;
.super Ljava/lang/Object;
.source "HadisChooser.java"

# interfaces
.implements Landroidx/appcompat/widget/SearchView$OnSuggestionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/tab_frags/HadisChooser;->onPrepareOptionsMenu(Landroid/view/Menu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/tab_frags/HadisChooser;


# direct methods
.method constructor <init>(Ling/galgaev/quran/tab_frags/HadisChooser;)V
    .locals 0

    .line 293
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/HadisChooser$1;->this$0:Ling/galgaev/quran/tab_frags/HadisChooser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuggestionClick(I)Z
    .locals 3

    .line 297
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser$1;->this$0:Ling/galgaev/quran/tab_frags/HadisChooser;

    invoke-static {v0}, Ling/galgaev/quran/tab_frags/HadisChooser;->access$000(Ling/galgaev/quran/tab_frags/HadisChooser;)Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/database/Cursor;

    const-string v0, "_id"

    .line 299
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 301
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 302
    iget-object v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser$1;->this$0:Ling/galgaev/quran/tab_frags/HadisChooser;

    invoke-virtual {v1}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 303
    iget-object v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser$1;->this$0:Ling/galgaev/quran/tab_frags/HadisChooser;

    invoke-static {v1}, Ling/galgaev/quran/tab_frags/HadisChooser;->access$100(Ling/galgaev/quran/tab_frags/HadisChooser;)[I

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget p1, v1, p1

    const-string v1, "page"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 304
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/HadisChooser$1;->this$0:Ling/galgaev/quran/tab_frags/HadisChooser;

    invoke-virtual {p1}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onSuggestionSelect(I)Z
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "onSuggestionSelect"

    .line 313
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
