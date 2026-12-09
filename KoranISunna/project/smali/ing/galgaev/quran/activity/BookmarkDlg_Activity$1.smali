.class Ling/galgaev/quran/activity/BookmarkDlg_Activity$1;
.super Ljava/lang/Object;
.source "BookmarkDlg_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/BookmarkDlg_Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/BookmarkDlg_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/BookmarkDlg_Activity;)V
    .locals 0

    .line 133
    iput-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity$1;->this$0:Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 136
    iget-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity$1;->this$0:Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-static {p1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->access$000(Ling/galgaev/quran/activity/BookmarkDlg_Activity;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 137
    iget-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity$1;->this$0:Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    iget-object p1, p1, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tvRange:Landroid/widget/TextView;

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u0438\u0430\u043f\u0430\u0437\u043e\u043d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    iget-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity$1;->this$0:Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    iget-object p1, p1, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tvComment:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 140
    iget-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity$1;->this$0:Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    iget-object p1, p1, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->edTextComment:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setVisibility(I)V

    return-void
.end method
