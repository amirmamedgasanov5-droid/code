.class public Ling/galgaev/quran/adapters/ReminderTabAdapter;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "ReminderTabAdapter.java"


# static fields
.field public static final CURRENT_TASK_FRAGMENT_POSITION:I = 0x0

.field public static final DONE_TASK_FRAGMENT_POSITION:I = 0x1


# instance fields
.field private currentTaskFragment:Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;

.field private doneTaskFragment:Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;

.field private numberOfTabs:I


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 26
    iput p2, p0, Ling/galgaev/quran/adapters/ReminderTabAdapter;->numberOfTabs:I

    .line 27
    new-instance p1, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderTabAdapter;->currentTaskFragment:Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;

    .line 28
    new-instance p1, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderTabAdapter;->doneTaskFragment:Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 46
    iget v0, p0, Ling/galgaev/quran/adapters/ReminderTabAdapter;->numberOfTabs:I

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 38
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderTabAdapter;->doneTaskFragment:Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;

    return-object p1

    .line 36
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderTabAdapter;->currentTaskFragment:Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;

    return-object p1
.end method
