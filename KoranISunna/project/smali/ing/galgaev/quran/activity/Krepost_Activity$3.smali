.class Ling/galgaev/quran/activity/Krepost_Activity$3;
.super Ljava/lang/Object;
.source "Krepost_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Krepost_Activity;->playerPanel()V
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

    .line 340
    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$3;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 343
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$3;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {p1}, Ling/galgaev/quran/activity/Krepost_Activity;->access$600(Ling/galgaev/quran/activity/Krepost_Activity;)Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity$3;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v1}, Ling/galgaev/quran/activity/Krepost_Activity;->access$400(Ling/galgaev/quran/activity/Krepost_Activity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/4 v3, 0x0

    aput v1, v0, v3

    aput v2, v0, v2

    invoke-virtual {p1, v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->playNewPos([I)V

    return-void
.end method
