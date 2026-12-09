.class Ling/galgaev/quran/First_SlidingTabs_Fragment$1;
.super Ljava/lang/Object;
.source "First_SlidingTabs_Fragment.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/First_SlidingTabs_Fragment;->slushaemPager(Landroidx/viewpager/widget/ViewPager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/First_SlidingTabs_Fragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/First_SlidingTabs_Fragment;)V
    .locals 0

    .line 134
    iput-object p1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment$1;->this$0:Ling/galgaev/quran/First_SlidingTabs_Fragment;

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

    .line 147
    iget-object v0, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment$1;->this$0:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    invoke-static {v0, p1}, Ling/galgaev/quran/First_SlidingTabs_Fragment;->access$002(Ling/galgaev/quran/First_SlidingTabs_Fragment;I)I

    .line 149
    iget-object p1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment$1;->this$0:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    iget-object p1, p1, Ling/galgaev/quran/First_SlidingTabs_Fragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 150
    iget-object v0, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment$1;->this$0:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    invoke-static {v0}, Ling/galgaev/quran/First_SlidingTabs_Fragment;->access$000(Ling/galgaev/quran/First_SlidingTabs_Fragment;)I

    move-result v0

    const-string v1, "start_page_pos"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 151
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
