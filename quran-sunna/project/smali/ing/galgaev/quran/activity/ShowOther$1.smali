.class Ling/galgaev/quran/activity/ShowOther$1;
.super Ljava/lang/Object;
.source "ShowOther.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/ShowOther;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/ShowOther;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/ShowOther;)V
    .locals 0

    .line 263
    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOther$1;->this$0:Ling/galgaev/quran/activity/ShowOther;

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

    .line 267
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther$1;->this$0:Ling/galgaev/quran/activity/ShowOther;

    invoke-virtual {v0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz v0, :cond_0

    .line 268
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther$1;->this$0:Ling/galgaev/quran/activity/ShowOther;

    invoke-virtual {v0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/Q_ListMiX;->scrolLV(I)V

    .line 270
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther$1;->this$0:Ling/galgaev/quran/activity/ShowOther;

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Ling/galgaev/quran/activity/ShowOther;->nomerAya:I

    return-void
.end method
