.class Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$3;
.super Ljava/lang/Object;
.source "HadisiNavaviFragment.java"

# interfaces
.implements Landroidx/appcompat/widget/SearchView$OnSuggestionListener;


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

    .line 211
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$3;->this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuggestionClick(I)Z
    .locals 1

    .line 215
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$3;->this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-static {v0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->access$000(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;)Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/database/Cursor;

    const-string v0, "_id"

    .line 216
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 217
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$3;->this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->access$100(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;Ljava/lang/Integer;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onSuggestionSelect(I)Z
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "onSuggestionSelect"

    .line 223
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
