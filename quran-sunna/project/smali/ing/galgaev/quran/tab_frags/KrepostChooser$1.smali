.class Ling/galgaev/quran/tab_frags/KrepostChooser$1;
.super Ljava/lang/Object;
.source "KrepostChooser.java"

# interfaces
.implements Landroidx/appcompat/widget/SearchView$OnSuggestionListener;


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

    .line 311
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser$1;->this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuggestionClick(I)Z
    .locals 4

    .line 315
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser$1;->this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-static {v0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->access$000(Ling/galgaev/quran/tab_frags/KrepostChooser;)Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/database/Cursor;

    const-string v0, "_id"

    .line 317
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 319
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x1

    const/16 v1, 0x83

    if-le p1, v1, :cond_0

    .line 322
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser$1;->this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-virtual {p1}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {p1, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->openAzkarMoreAct(Landroid/content/Context;I)V

    return v0

    .line 326
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 327
    iget-object v2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser$1;->this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-virtual {v2}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 328
    iget-object v2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser$1;->this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-static {v2}, Ling/galgaev/quran/tab_frags/KrepostChooser;->access$100(Ling/galgaev/quran/tab_frags/KrepostChooser;)[I

    move-result-object v2

    aget p1, v2, p1

    const-string v2, "page"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 329
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser$1;->this$0:Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-virtual {p1}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    return v0
.end method

.method public onSuggestionSelect(I)Z
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "onSuggestionSelect"

    .line 338
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
