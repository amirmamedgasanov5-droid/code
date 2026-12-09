.class public Ling/galgaev/quran/activity/KrepostAddDua_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "KrepostAddDua_Activity.java"

# interfaces
.implements Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;


# instance fields
.field private adapter:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

.field protected layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private searchView:Landroidx/appcompat/widget/SearchView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;
    .locals 0

    .line 28
    iget-object p0, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->adapter:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 38
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0075

    .line 40
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->setContentView(I)V

    const p1, 0x7f090270

    .line 43
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const p1, 0x7f0902a0

    .line 44
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SearchView;

    iput-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->searchView:Landroidx/appcompat/widget/SearchView;

    .line 45
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 47
    iget-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 49
    new-instance p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->adapter:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    .line 50
    iget-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->adapter:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const p1, 0x7f090329

    .line 52
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    if-eqz p1, :cond_0

    .line 54
    invoke-virtual {p0}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600f9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setTitleTextColor(I)V

    .line 55
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 59
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->searchView:Landroidx/appcompat/widget/SearchView;

    new-instance v0, Ling/galgaev/quran/activity/KrepostAddDua_Activity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/KrepostAddDua_Activity$1;-><init>(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/SearchView$OnQueryTextListener;)V

    const p1, 0x7f0900e6

    .line 76
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 77
    new-instance v0, Ling/galgaev/quran/activity/KrepostAddDua_Activity$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/KrepostAddDua_Activity$2;-><init>(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 90
    invoke-virtual {p0}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d000d

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 92
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onDuaAdded(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 2

    .line 157
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "KrepostAddDua_Activity.onDuaAdded(ModelDua newDua)"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->adapter:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addDua(Ling/galgaev/quran/objects/ModelDua;Z)V

    return-void
.end method

.method public onDuaAddingCancel()V
    .locals 0

    return-void
.end method

.method public onDuaEdited(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 2

    .line 163
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "KrepostAddDua_Activity.onDuaEdited(ModelDua updatedDua)"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iget-object v0, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->adapter:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->updateDua(Ling/galgaev/quran/objects/ModelDua;)V

    .line 165
    iget-object v0, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->adapter:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->updateDB(Ling/galgaev/quran/objects/ModelDua;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 99
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f09012c

    if-eq v0, v1, :cond_1

    const v1, 0x7f090130

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->showAlert_Dialog()V

    goto :goto_0

    .line 104
    :cond_1
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "user_dua"

    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ling/galgaev/quran/iodata/DB_ImExport;->exportDB(Landroid/content/Context;Ljava/lang/String;)V

    .line 119
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onStart()V
    .locals 0

    .line 152
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    return-void
.end method

.method public showAlert_Dialog()V
    .locals 3

    .line 130
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0412\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0438\u0437 \u0440\u0435\u0437\u0435\u0440\u0432\u0430"

    .line 131
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    const-string v1, "\u0422\u0435\u043a\u0443\u0449\u0438\u0435 \u0437\u0430\u043a\u043b\u0430\u0434\u043a\u0438 \u0431\u0443\u0434\u0443\u0442 \u0443\u0434\u0430\u043b\u0435\u043d\u044b"

    .line 132
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 134
    new-instance v1, Ling/galgaev/quran/activity/KrepostAddDua_Activity$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/KrepostAddDua_Activity$3;-><init>(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)V

    const-string v2, "\u0414\u0430"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 141
    new-instance v1, Ling/galgaev/quran/activity/KrepostAddDua_Activity$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/KrepostAddDua_Activity$4;-><init>(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)V

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    const/4 v1, 0x1

    .line 145
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 146
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method
