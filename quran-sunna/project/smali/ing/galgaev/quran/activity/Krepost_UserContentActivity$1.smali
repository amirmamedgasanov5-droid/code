.class Ling/galgaev/quran/activity/Krepost_UserContentActivity$1;
.super Ljava/lang/Object;
.source "Krepost_UserContentActivity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Krepost_UserContentActivity;->setupStandartPager()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Krepost_UserContentActivity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Krepost_UserContentActivity;)V
    .locals 0

    .line 143
    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity$1;->this$0:Ling/galgaev/quran/activity/Krepost_UserContentActivity;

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

    .line 155
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity$1;->this$0:Ling/galgaev/quran/activity/Krepost_UserContentActivity;

    iput p1, v0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->curentPagePos:I

    return-void
.end method
