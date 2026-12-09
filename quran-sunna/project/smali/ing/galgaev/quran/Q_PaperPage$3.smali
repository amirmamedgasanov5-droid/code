.class Ling/galgaev/quran/Q_PaperPage$3;
.super Ljava/lang/Object;
.source "Q_PaperPage.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_PaperPage;->openPage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_PaperPage;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_PaperPage;)V
    .locals 0

    .line 614
    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage$3;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 2

    .line 637
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPageScrollStateChanged "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 624
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPageSelected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 626
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage$3;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-static {v0, p1}, Ling/galgaev/quran/Q_PaperPage;->access$300(Ling/galgaev/quran/Q_PaperPage;I)V

    .line 627
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage$3;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-static {v0, p1}, Ling/galgaev/quran/Q_PaperPage;->access$400(Ling/galgaev/quran/Q_PaperPage;I)V

    return-void
.end method
