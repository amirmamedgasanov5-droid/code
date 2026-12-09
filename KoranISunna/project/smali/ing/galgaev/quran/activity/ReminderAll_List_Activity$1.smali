.class Ling/galgaev/quran/activity/ReminderAll_List_Activity$1;
.super Ljava/lang/Object;
.source "ReminderAll_List_Activity.java"

# interfaces
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/ReminderAll_List_Activity;->setUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

.field final synthetic val$viewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/ReminderAll_List_Activity;Landroidx/viewpager/widget/ViewPager;)V
    .locals 0

    .line 146
    iput-object p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity$1;->this$0:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iput-object p2, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity$1;->val$viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0

    return-void
.end method

.method public onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 1

    .line 149
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity$1;->val$viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I

    move-result p1

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0

    return-void
.end method
