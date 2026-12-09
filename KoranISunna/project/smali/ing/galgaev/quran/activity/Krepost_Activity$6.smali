.class Ling/galgaev/quran/activity/Krepost_Activity$6;
.super Ljava/lang/Object;
.source "Krepost_Activity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Krepost_Activity;->setupStandartPager()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Krepost_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Krepost_Activity;)V
    .locals 0

    .line 388
    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$6;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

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

    .line 400
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$6;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iput p1, v0, Ling/galgaev/quran/activity/Krepost_Activity;->curentPagePos:I

    .line 401
    invoke-static {v0, p1}, Ling/galgaev/quran/activity/Krepost_Activity;->access$700(Ling/galgaev/quran/activity/Krepost_Activity;I)V

    return-void
.end method
