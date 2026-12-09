.class public Ling/galgaev/quran/activity/ReminderAll_List_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ReminderAll_List_Activity.java"

# interfaces
.implements Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;
.implements Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment$OnTaskDoneListener;
.implements Ling/galgaev/quran/fragments/ReminderDoneTaskFragment$OnTaskRestoreListener;
.implements Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;


# instance fields
.field currentTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

.field public db_reminder:Ling/galgaev/quran/database/DB_Reminder;

.field doneTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

.field fragmentManager:Landroidx/fragment/app/FragmentManager;

.field private isScreenDetectorON:Z

.field private menuScreenDetect:Landroid/view/MenuItem;

.field private sPref:Landroid/content/SharedPreferences;

.field searchView:Landroidx/appcompat/widget/SearchView;

.field tabAdapter:Ling/galgaev/quran/adapters/ReminderTabAdapter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private setUI()V
    .locals 5

    const v0, 0x7f090329

    .line 130
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600f9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setTitleTextColor(I)V

    .line 133
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    :cond_0
    const v0, 0x7f090300

    .line 136
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/tabs/TabLayout;

    .line 137
    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v1

    const v2, 0x7f1000eb

    invoke-virtual {v1, v2}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V

    .line 138
    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v1

    const v2, 0x7f1000f7

    invoke-virtual {v1, v2}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V

    const v1, 0x7f09020f

    .line 140
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    .line 141
    new-instance v2, Ling/galgaev/quran/adapters/ReminderTabAdapter;

    iget-object v3, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ling/galgaev/quran/adapters/ReminderTabAdapter;-><init>(Landroidx/fragment/app/FragmentManager;I)V

    iput-object v2, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->tabAdapter:Ling/galgaev/quran/adapters/ReminderTabAdapter;

    .line 143
    iget-object v2, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->tabAdapter:Ling/galgaev/quran/adapters/ReminderTabAdapter;

    invoke-virtual {v1, v2}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 144
    new-instance v2, Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;

    invoke-direct {v2, v0}, Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;-><init>(Lcom/google/android/material/tabs/TabLayout;)V

    invoke-virtual {v1, v2}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 146
    new-instance v2, Ling/galgaev/quran/activity/ReminderAll_List_Activity$1;

    invoke-direct {v2, p0, v1}, Ling/galgaev/quran/activity/ReminderAll_List_Activity$1;-><init>(Ling/galgaev/quran/activity/ReminderAll_List_Activity;Landroidx/viewpager/widget/ViewPager;)V

    invoke-virtual {v0, v2}, Lcom/google/android/material/tabs/TabLayout;->addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V

    .line 162
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->searchView:Landroidx/appcompat/widget/SearchView;

    new-instance v1, Ling/galgaev/quran/activity/ReminderAll_List_Activity$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity$2;-><init>(Ling/galgaev/quran/activity/ReminderAll_List_Activity;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/SearchView$OnQueryTextListener;)V

    .line 180
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->tabAdapter:Ling/galgaev/quran/adapters/ReminderTabAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/ReminderTabAdapter;->getItem(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;

    iput-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->currentTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    .line 181
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->tabAdapter:Ling/galgaev/quran/adapters/ReminderTabAdapter;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/ReminderTabAdapter;->getItem(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;

    iput-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->doneTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    const v0, 0x7f0900e6

    .line 184
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 185
    new-instance v1, Ling/galgaev/quran/activity/ReminderAll_List_Activity$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity$3;-><init>(Ling/galgaev/quran/activity/ReminderAll_List_Activity;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method checkDataAfterRestoreActivity()V
    .locals 0

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 229
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->searchView:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/SearchView;->isIconified()Z

    move-result v0

    if-nez v0, :cond_0

    .line 230
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->searchView:Landroidx/appcompat/widget/SearchView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SearchView;->setIconified(Z)V

    goto :goto_0

    .line 232
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 54
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00e0

    .line 55
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->setContentView(I)V

    const p1, 0x7f090329

    .line 59
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    .line 60
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 62
    new-instance p1, Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Ling/galgaev/quran/database/DB_Reminder;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    .line 63
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    const p1, 0x7f0902a0

    .line 65
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SearchView;

    iput-object p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->searchView:Landroidx/appcompat/widget/SearchView;

    .line 68
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->sPref:Landroid/content/SharedPreferences;

    sget-object v0, Ling/galgaev/quran/ScreenReceiver;->SCREEN_REMINDER_TURN_ON_PREF_KEY:Ljava/lang/String;

    sget-boolean v1, Ling/galgaev/quran/ScreenReceiver;->SCREEN_REMINDER_TURN_ON_PREF_VALUE:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->isScreenDetectorON:Z

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->setUI()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 82
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0018

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f090298

    .line 87
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->menuScreenDetect:Landroid/view/MenuItem;

    .line 88
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->menuScreenDetect:Landroid/view/MenuItem;

    iget-boolean v1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->isScreenDetectorON:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 102
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 109
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090298

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->isScreenDetectorON:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->isScreenDetectorON:Z

    .line 114
    iget-boolean v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->isScreenDetectorON:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 115
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/ScreenReceiver;->SCREEN_REMINDER_TURN_ON_PREF_KEY:Ljava/lang/String;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->isScreenDetectorON:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .locals 0

    .line 196
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 201
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 202
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->checkDataAfterRestoreActivity()V

    return-void
.end method

.method public onTaskAdded(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 2

    .line 207
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->currentTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->addTask(Ling/galgaev/quran/objects/ModelTask;Z)V

    return-void
.end method

.method public onTaskAddingCancel()V
    .locals 4

    .line 213
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const-string v1, "\u041d\u0430\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u0435 \u043d\u0435 \u0441\u043e\u0437\u0434\u0430\u043d\u043e"

    const/16 v2, 0x30

    const/16 v3, 0x64

    invoke-direct {v0, p0, v1, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method

.method public onTaskDone(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 2

    .line 218
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->doneTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->addTask(Ling/galgaev/quran/objects/ModelTask;Z)V

    return-void
.end method

.method public onTaskEdited(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 1

    .line 239
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->currentTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->updateTask(Ling/galgaev/quran/objects/ModelTask;)V

    .line 240
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Reminder;->update()Ling/galgaev/quran/database/DB_Reminder_UpdateManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->task(Ling/galgaev/quran/objects/ModelTask;)V

    return-void
.end method

.method public onTaskRestore(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 2

    .line 223
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->currentTaskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->addTask(Ling/galgaev/quran/objects/ModelTask;Z)V

    return-void
.end method
