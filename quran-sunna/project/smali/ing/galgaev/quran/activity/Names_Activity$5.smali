.class Ling/galgaev/quran/activity/Names_Activity$5;
.super Ljava/lang/Object;
.source "Names_Activity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Names_Activity;->slushaemPager(Landroidx/viewpager/widget/ViewPager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Names_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Names_Activity;)V
    .locals 0

    .line 267
    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity$5;->this$0:Ling/galgaev/quran/activity/Names_Activity;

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

    .line 280
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity$5;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    iput p1, v0, Ling/galgaev/quran/activity/Names_Activity;->curentPagePos:I

    return-void
.end method
