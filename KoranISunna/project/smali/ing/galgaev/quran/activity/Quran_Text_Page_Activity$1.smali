.class Ling/galgaev/quran/activity/Quran_Text_Page_Activity$1;
.super Ljava/lang/Object;
.source "Quran_Text_Page_Activity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Quran_Text_Page_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Quran_Text_Page_Activity;)V
    .locals 0

    .line 178
    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Text_Page_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 191
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Text_Page_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->access$000(Ling/galgaev/quran/activity/Quran_Text_Page_Activity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Text_Page_Activity;

    invoke-virtual {v1, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getPageName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
