.class Ling/galgaev/quran/activity/BookmarkDlg_Activity$2;
.super Ljava/lang/Object;
.source "BookmarkDlg_Activity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/BookmarkDlg_Activity;->setSpinner()V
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

    .line 158
    iput-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity$2;->this$0:Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const/4 p2, 0x0

    .line 165
    invoke-virtual {p1, p2}, Landroid/widget/AdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_0

    const p2, 0x7f090305

    .line 169
    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    const p3, 0x7f0900a9

    .line 170
    invoke-virtual {p1, p3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    .line 172
    iget-object p3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity$2;->this$0:Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    const p4, 0x7f1001a7

    invoke-virtual {p3, p4}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p3, 0x11

    .line 173
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p2, 0x4

    .line 174
    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
