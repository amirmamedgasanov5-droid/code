.class Ling/galgaev/quran/activity/ShowOtherWords$4;
.super Ljava/lang/Object;
.source "ShowOtherWords.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/ShowOtherWords;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/ShowOtherWords;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/ShowOtherWords;)V
    .locals 0

    .line 450
    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$4;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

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
    .locals 1

    .line 453
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords$4;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/activity/ShowOtherWords;->setTitleAyaText(I)V

    return-void
.end method
