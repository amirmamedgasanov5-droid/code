.class Ling/galgaev/quran/activity/ReminderAll_List_Activity$2;
.super Ljava/lang/Object;
.source "ReminderAll_List_Activity.java"

# interfaces
.implements Landroidx/appcompat/widget/SearchView$OnQueryTextListener;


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


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/ReminderAll_List_Activity;)V
    .locals 0

    .line 162
    iput-object p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity$2;->this$0:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 1

    .line 171
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity$2;->this$0:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->currentTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->findTasks(Ljava/lang/String;)V

    .line 173
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity$2;->this$0:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->doneTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->findTasks(Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
