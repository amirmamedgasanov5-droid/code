.class public Ling/galgaev/quran/First_Main_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "First_Main_Activity.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;


# static fields
.field private static final GUIDE_PAGE:Ljava/lang/String; = "\u0423\u043a\u0430\u0437\u0430\u0442\u0435\u043b\u0438"

.field private static final HADISI_PAGE:Ljava/lang/String; = "40 \u0425\u0430\u0434\u0438\u0441\u043e\u0432"

.field public static final KEY_MAIN_THEME:Ljava/lang/String; = "theme_ver"

.field private static final KREPOST_PAGE:Ljava/lang/String; = "\u041a\u0440\u0435\u043f\u043e\u0441\u0442\u044c \u041c\u0443\u0441\u0443\u043b\u044c\u043c\u0430\u043d\u0438\u043d\u0430"

.field private static final MAIN_PAGE:Ljava/lang/String; = "\u0418\u0441\u043b\u0430\u043c"

.field private static final NAMES_PAGE:Ljava/lang/String; = "99 \u0418\u043c\u0435\u043d \u0410\u043b\u043b\u0430\u0445\u0430"

.field private static final NICE_READ_PAGE:Ljava/lang/String; = "\u041a\u0440\u0430\u0441\u0438\u0432\u043e\u0435 \u0447\u0442\u0435\u043d\u0438\u0435"

.field private static final QURAN_PAGE:Ljava/lang/String; = "\u041a\u043e\u0440\u0430\u043d"

.field private static final STARS_PAGE:Ljava/lang/String; = "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

.field public static final TAG:Ljava/lang/String; = "MainActivity"

.field public static final THEME_BASE:I = 0x1

.field public static final THEME_BASE_DEFAULT:I = 0x2

.field public static final THEME_NIGHT:I = 0x2


# instance fields
.field private appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

.field private coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field dlgGoTo:Landroidx/appcompat/app/AppCompatDialogFragment;

.field final firstStart:Ljava/lang/String;

.field fragManager:Landroidx/fragment/app/FragmentManager;

.field isMainPage:Z

.field last_inBoxFragment:Landroidx/fragment/app/Fragment;

.field private mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field optionsMenu:Landroid/view/Menu;

.field public recyclerview:Landroidx/recyclerview/widget/RecyclerView;

.field final refreshDB:Ljava/lang/String;

.field slide_mainFragment:Ling/galgaev/quran/First_SlidingTabs_Fragment;

.field sp_Menu:Landroid/content/SharedPreferences;

.field toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

.field private toolbar:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 76
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "perviipusk_40"

    .line 81
    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->firstStart:Ljava/lang/String;

    const-string v0, "refreshDB_9"

    .line 82
    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->refreshDB:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$001(Ling/galgaev/quran/First_Main_Activity;)V
    .locals 0

    .line 76
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method private bokovayaPanel()V
    .locals 8

    const v0, 0x7f0900d7

    .line 243
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 246
    new-instance v0, Ling/galgaev/quran/First_Main_Activity$1;

    iget-object v4, p0, Ling/galgaev/quran/First_Main_Activity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v5, p0, Ling/galgaev/quran/First_Main_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const v6, 0x7f1000fa

    const v7, 0x7f1000f9

    move-object v1, v0

    move-object v2, p0

    move-object v3, p0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/First_Main_Activity$1;-><init>(Ling/galgaev/quran/First_Main_Activity;Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    .line 257
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    invoke-virtual {v0}, Landroidx/appcompat/app/ActionBarDrawerToggle;->syncState()V

    .line 259
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->leftPanel()V

    return-void
.end method

.method private checkDBver()V
    .locals 4

    .line 675
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "ModifOld_NoGroup"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v2, :cond_0

    .line 677
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 678
    new-instance v1, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-direct {v1, p0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->modifBookmarks_withoutTags()V

    .line 679
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 682
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "refreshDB_9"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 685
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "dosh.ha"

    .line 687
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->deleteDatabase(Ljava/lang/String;)Z

    const-string v0, "myLogs"

    const-string v1, "*,*,* = \u0423\u0434\u0430\u043b\u0438\u043b \u043f\u0440\u0435\u0434. \u0431\u0430\u0437\u0443"

    .line 688
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 697
    invoke-static {}, Ling/galgaev/quran/dialog/DialogExtractProgress;->newInstance()Ling/galgaev/quran/dialog/DialogExtractProgress;

    move-result-object v0

    .line 699
    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v2, "DialogExtractProgress"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private exists_PNG_path()V
    .locals 3

    .line 662
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "png/70_21.png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 665
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 666
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "PNGVisibilityChb"

    .line 667
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 668
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private leftPanel()V
    .locals 6

    const v0, 0x7f090349

    .line 267
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 268
    invoke-static {}, Ling/galgaev/quran/common/UtilsTime;->getNowDateHijraDMY()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090196

    .line 271
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    .line 272
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, p0, v3, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 273
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 276
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v3, "\u041a\u043d\u0438\u0433\u0438"

    invoke-direct {v1, v2, v3}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    .line 277
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    .line 278
    iget-object v3, v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v4, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v5, "\u0412\u0441\u0435 \u041a\u043d\u0438\u0433\u0438"

    invoke-direct {v4, v5}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    iget-object v3, v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v4, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v5, "\u041a\u043e\u0440\u0430\u043d"

    invoke-direct {v4, v5}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 280
    iget-object v3, v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v4, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v5, "\u0418\u043c\u0435\u043d\u0430 \u0410\u043b\u043b\u0430\u0445\u0430"

    invoke-direct {v4, v5}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    iget-object v3, v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v4, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v5, "\u041a\u0440\u0435\u043f\u043e\u0441\u0442\u044c"

    invoke-direct {v4, v5}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    iget-object v3, v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v4, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v5, "\u0425\u0430\u0434\u0438\u0441\u044b"

    invoke-direct {v4, v5}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    iget-object v3, v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v4, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v5, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    invoke-direct {v4, v5}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 285
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 287
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e"

    invoke-direct {v1, v2, v3}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 289
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v2, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e\u0435 \u0427\u0442\u0435\u043d\u0438\u0435"

    invoke-direct {v1, v2}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 290
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v2, "\u0421\u043b\u043e\u0432\u0430 \u0443\u0447\u0435\u043d\u044b\u0445"

    invoke-direct {v1, v2}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 291
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v2, "\u041d\u0430\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u044f"

    invoke-direct {v1, v2}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v2, "\u0423\u043a\u0430\u0437\u0430\u0442\u0435\u043b\u0438"

    invoke-direct {v1, v2}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 293
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v2, "\u0421\u043f\u0440\u0430\u0432\u043a\u0430"

    invoke-direct {v1, v2}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 294
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v2, "\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"

    invoke-direct {v1, v2}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v2, "\u041e \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435"

    invoke-direct {v1, v2}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    const-string v2, "\u0412\u0441\u0435 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-direct {v1, v2}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 298
    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private makeChtecINDX(Landroid/content/SharedPreferences$Editor;Z)V
    .locals 6

    .line 803
    invoke-virtual {p0}, Ling/galgaev/quran/First_Main_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p2, :cond_0

    const v1, 0x7f0334b2

    goto :goto_0

    :cond_0
    const v1, 0x7f0334b1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz p2, :cond_1

    .line 808
    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecBezintrvl"

    const-string v3, "nasser_bin_ali_alqatami"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 810
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecInterval"

    const-string v3, "Alafasy_128kbps"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 815
    :goto_1
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    if-ge v3, v2, :cond_3

    aget-object v5, v0, v3

    .line 816
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    if-eqz p2, :cond_4

    const-string p2, "Indx_Chtec_Bezintrvl"

    goto :goto_4

    :cond_4
    const-string p2, "Indx_Chtec_Interval"

    .line 822
    :goto_4
    invoke-interface {p1, p2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method private openHelp()V
    .locals 3

    .line 394
    new-instance v0, Landroid/content/Intent;

    const-string v1, "https://www.youtube.com/playlist?list=PL3BqNoBVlQ-ySUQ54tlUdbATA1tQCHB-A"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private perviiPusk()V
    .locals 12

    .line 707
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->checkDBver()V

    .line 709
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "perviipusk_40"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v3, "PerevodVisibilityChb"

    const-string v4, "ChooseFont_Perevod"

    const-string v5, "ArabCentre"

    const-string v6, "ChooseFont_Arab"

    const-string v7, "Choose_Quran_text"

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ne v0, v2, :cond_0

    .line 711
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 713
    sget-object v10, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v10, v10, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v7, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    sget-object v11, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v11, v11, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 714
    invoke-interface {v10, v6, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    .line 715
    invoke-interface {v10, v5, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    sget-object v11, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_23:Ljava/lang/String;

    .line 716
    invoke-interface {v10, v4, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    .line 717
    invoke-interface {v10, v3, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 719
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 721
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->startMessage()V

    .line 727
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 729
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 730
    sget-object v10, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v10, v10, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v7, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    sget-object v10, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v10, v10, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 731
    invoke-interface {v7, v6, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 732
    invoke-interface {v6, v5, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    sget-object v6, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_23:Ljava/lang/String;

    .line 733
    invoke-interface {v5, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 734
    invoke-interface {v4, v3, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 735
    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 738
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "perviipusk_35"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 741
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->setFirstNotif()V

    .line 743
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 744
    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 745
    new-instance v0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-direct {v0, p0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->modifBookmarks_withoutTags()V

    .line 749
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "perviipusk_27"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_3

    .line 752
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 753
    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 754
    invoke-direct {p0, v0, v8}, Ling/galgaev/quran/First_Main_Activity;->makeChtecINDX(Landroid/content/SharedPreferences$Editor;Z)V

    .line 755
    invoke-direct {p0, v0, v9}, Ling/galgaev/quran/First_Main_Activity;->makeChtecINDX(Landroid/content/SharedPreferences$Editor;Z)V

    .line 756
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 761
    :cond_3
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "perviipusk_10"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_4

    .line 763
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 764
    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 766
    new-instance v1, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x3

    .line 767
    invoke-virtual {v1, v2}, Ling/galgaev/quran/common/ThemeFontsConfig;->chageTheme(I)V

    const-string v1, "ing.galgaev.quran_preferences"

    const-string v2, "main_Quran_Mode"

    .line 769
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 770
    invoke-virtual {p0, v1, v8}, Ling/galgaev/quran/First_Main_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "lastSura"

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "lastSuraInQuranMode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 772
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "pref_Common"

    .line 775
    invoke-virtual {p0, v0, v8}, Ling/galgaev/quran/First_Main_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 776
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "starsLastMenuInBox"

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    return-void
.end method

.method private setDefaultBookCheckedInNavigationMenu()V
    .locals 1

    .line 636
    iget-boolean v0, p0, Ling/galgaev/quran/First_Main_Activity;->isMainPage:Z

    return-void
.end method

.method private setFirstNotif()V
    .locals 2

    .line 790
    const-class v0, Ling/galgaev/quran/Notif/AlarmReceiver;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Ling/galgaev/quran/Notif/Notif_Scheduler;->cancelReminder(Landroid/content/Context;Ljava/lang/Class;I)V

    .line 791
    const-class v0, Ling/galgaev/quran/Notif/AlarmReceiver;

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Ling/galgaev/quran/Notif/Notif_Scheduler;->cancelReminder(Landroid/content/Context;Ljava/lang/Class;I)V

    .line 794
    invoke-static {p0}, Ling/galgaev/quran/Notif/Notif_loader;->setAllRemindNotifications(Landroid/content/Context;)V

    return-void
.end method

.method private setMainQuranMode(Ljava/lang/String;)V
    .locals 4

    .line 591
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "main_Quran_Mode"

    .line 592
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x0

    .line 593
    invoke-virtual {p0, p1, v1}, Ling/galgaev/quran/First_Main_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v2, "lastSura"

    const/4 v3, 0x1

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const-string v2, "lastSuraInQuranMode"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 594
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 596
    iget-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->optionsMenu:Landroid/view/Menu;

    const v0, 0x7f0901bc

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 597
    iget-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->optionsMenu:Landroid/view/Menu;

    const v0, 0x7f0901b9

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 598
    iget-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->optionsMenu:Landroid/view/Menu;

    const v0, 0x7f0901ba

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 599
    iget-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->optionsMenu:Landroid/view/Menu;

    const v0, 0x7f0901bb

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    return-void
.end method

.method private startFileManager()V
    .locals 2

    .line 837
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 838
    const-class v1, Ling/galgaev/quran/activity/FileManager;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 839
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startMessage()V
    .locals 2

    .line 829
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 830
    const-class v1, Ling/galgaev/quran/activity/VaiMessage;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 831
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public getExternalStorageFiles()[Ljava/io/File;
    .locals 1

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 219
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 221
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 223
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public leftPanelSelected(Ljava/lang/String;)V
    .locals 5

    .line 304
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, "\u0423\u043a\u0430\u0437\u0430\u0442\u0435\u043b\u0438"

    const-string v3, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    const-string v4, "\u041a\u043e\u0440\u0430\u043d"

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "\u041e \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xb

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "\u0412\u0441\u0435 \u041a\u043d\u0438\u0433\u0438"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto/16 :goto_1

    :sswitch_2
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x7

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "\u041a\u0440\u0435\u043f\u043e\u0441\u0442\u044c"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "\u0425\u0430\u0434\u0438\u0441\u044b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_5
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_6
    const-string v0, "\u0421\u043b\u043e\u0432\u0430 \u0443\u0447\u0435\u043d\u044b\u0445"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xc

    goto :goto_1

    :sswitch_7
    const-string v0, "\u041d\u0430\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u044f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xd

    goto :goto_1

    :sswitch_8
    const-string v0, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e\u0435 \u0427\u0442\u0435\u043d\u0438\u0435"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    goto :goto_1

    :sswitch_9
    const-string v0, "\u0421\u043f\u0440\u0430\u0432\u043a\u0430"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xa

    goto :goto_1

    :sswitch_a
    const-string v0, "\u0412\u0441\u0435 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x9

    goto :goto_1

    :sswitch_b
    const-string v0, "\u0418\u043c\u0435\u043d\u0430 \u0410\u043b\u043b\u0430\u0445\u0430"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_c
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_d
    const-string v0, "\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto/16 :goto_2

    .line 372
    :pswitch_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 373
    invoke-virtual {p0, p1}, Ling/galgaev/quran/First_Main_Activity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 363
    :pswitch_1
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 364
    const-class v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 367
    invoke-virtual {p0, p1}, Ling/galgaev/quran/First_Main_Activity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 356
    :pswitch_2
    new-instance p1, Landroid/content/Intent;

    const-class v0, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 357
    const-class v0, Ling/galgaev/quran/menu/MenuF_About;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, ":android:show_fragment"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, ":android:no_headers"

    .line 358
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 359
    invoke-virtual {p0, p1}, Ling/galgaev/quran/First_Main_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 352
    :pswitch_3
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->openHelp()V

    goto :goto_2

    .line 346
    :pswitch_4
    new-instance p1, Landroid/content/Intent;

    const-class v0, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 347
    invoke-virtual {p0, p1}, Ling/galgaev/quran/First_Main_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 342
    :pswitch_5
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->startMessage()V

    goto :goto_2

    .line 338
    :pswitch_6
    new-instance p1, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;-><init>()V

    invoke-virtual {p0, v2, p1}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    goto :goto_2

    .line 333
    :pswitch_7
    new-instance p1, Ling/galgaev/quran/fragments/NiceReadListFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/NiceReadListFragment;-><init>()V

    invoke-virtual {p0, v4, p1}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    goto :goto_2

    .line 328
    :pswitch_8
    new-instance p1, Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;-><init>()V

    invoke-virtual {p0, v3, p1}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    goto :goto_2

    .line 324
    :pswitch_9
    new-instance p1, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;-><init>()V

    const-string v0, "40 \u0425\u0430\u0434\u0438\u0441\u043e\u0432"

    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    goto :goto_2

    .line 320
    :pswitch_a
    new-instance p1, Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/KrepostChooser;-><init>()V

    const-string v0, "\u041a\u0440\u0435\u043f\u043e\u0441\u0442\u044c \u041c\u0443\u0441\u0443\u043b\u044c\u043c\u0430\u043d\u0438\u043d\u0430"

    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    goto :goto_2

    .line 316
    :pswitch_b
    new-instance p1, Ling/galgaev/quran/tab_frags/NamesFragment;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/NamesFragment;-><init>()V

    const-string v0, "99 \u0418\u043c\u0435\u043d \u0410\u043b\u043b\u0430\u0445\u0430"

    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    goto :goto_2

    .line 312
    :pswitch_c
    new-instance p1, Ling/galgaev/quran/fragments/QuranNisposlanFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;-><init>()V

    invoke-virtual {p0, v4, p1}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    goto :goto_2

    .line 308
    :pswitch_d
    iget-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->slide_mainFragment:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    const-string v0, "\u0418\u0441\u043b\u0430\u043c"

    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    .line 377
    :goto_2
    iget-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {p1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x56294742 -> :sswitch_d
        -0x2e08c0c4 -> :sswitch_c
        -0x215d69f9 -> :sswitch_b
        -0x1efe1215 -> :sswitch_a
        -0x18a61486 -> :sswitch_9
        -0x11d93e68 -> :sswitch_8
        0xf92c693 -> :sswitch_7
        0x1e4ea1c4 -> :sswitch_6
        0x3bca8c69 -> :sswitch_5
        0x4f81b4d9 -> :sswitch_4
        0x4fb52bdd -> :sswitch_3
        0x57263902 -> :sswitch_2
        0x62680960 -> :sswitch_1
        0x6b4cc3ad -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 4

    .line 607
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 608
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(I)V

    return-void

    .line 612
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/First_Main_Activity;->isMainPage:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 614
    iput-boolean v0, p0, Ling/galgaev/quran/First_Main_Activity;->isMainPage:Z

    .line 616
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const v1, 0x7f0900f2

    .line 617
    iget-object v2, p0, Ling/galgaev/quran/First_Main_Activity;->slide_mainFragment:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    const-string v3, "MainActivity"

    invoke-virtual {v0, v1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 618
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 620
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const-string v1, "\u0418\u0441\u043b\u0430\u043c"

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    invoke-direct {p0, v1}, Ling/galgaev/quran/First_Main_Activity;->updateLogo(Ljava/lang/CharSequence;)V

    .line 622
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->setDefaultBookCheckedInNavigationMenu()V

    return-void

    .line 631
    :cond_1
    invoke-static {p0}, Ling/galgaev/quran/First_Main_Activity;->access$001(Ling/galgaev/quran/First_Main_Activity;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 114
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "myLogs"

    const-string v0, "-- \u041f\u0420\u0418\u041b\u041e\u0416\u0415\u041d\u0418\u0415 \u0421\u0422\u0410\u0420\u0422\u041e\u041d\u0423\u041b\u041e --"

    .line 115
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    .line 120
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x2

    const-string v2, "theme_ver"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_0

    const v0, 0x7f1100d2

    .line 123
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->setTheme(I)V

    const v0, 0x7f060029

    goto :goto_0

    :cond_0
    const v0, 0x7f06001c

    .line 127
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    .line 128
    invoke-virtual {p0}, Ling/galgaev/quran/First_Main_Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_1
    const v0, 0x7f0c0022

    .line 134
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->setContentView(I)V

    const v0, 0x7f090003

    .line 137
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const v0, 0x7f090045

    .line 138
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

    const v0, 0x7f090329

    .line 139
    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 140
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const-string v1, "\u0418\u0441\u043b\u0430\u043c"

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    invoke-direct {p0, v1}, Ling/galgaev/quran/First_Main_Activity;->updateLogo(Ljava/lang/CharSequence;)V

    .line 143
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 146
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->bokovayaPanel()V

    .line 166
    invoke-virtual {p0}, Ling/galgaev/quran/First_Main_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    .line 168
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v1, "MainActivity"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->last_inBoxFragment:Landroidx/fragment/app/Fragment;

    .line 171
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->last_inBoxFragment:Landroidx/fragment/app/Fragment;

    if-nez v0, :cond_2

    const/4 p1, 0x1

    .line 172
    iput-boolean p1, p0, Ling/galgaev/quran/First_Main_Activity;->isMainPage:Z

    .line 175
    new-instance p1, Ling/galgaev/quran/First_SlidingTabs_Fragment;

    invoke-direct {p1}, Ling/galgaev/quran/First_SlidingTabs_Fragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->slide_mainFragment:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    .line 177
    iget-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const v0, 0x7f0900f2

    .line 178
    iget-object v2, p0, Ling/galgaev/quran/First_Main_Activity;->slide_mainFragment:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    invoke-virtual {p1, v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 180
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    goto :goto_1

    .line 185
    :cond_2
    instance-of v1, v0, Ling/galgaev/quran/First_SlidingTabs_Fragment;

    if-eqz v1, :cond_3

    .line 186
    check-cast v0, Ling/galgaev/quran/First_SlidingTabs_Fragment;

    iput-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->slide_mainFragment:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    const-string v0, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0439 \u0444\u0440\u0430\u0433\u043c\u0435\u043d\u0442 \u0411\u044b\u043b slide_mainFragment \u0441\u0441\u044b\u043b\u043a\u0430 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430"

    .line 187
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 188
    :cond_3
    new-instance p1, Ling/galgaev/quran/First_SlidingTabs_Fragment;

    invoke-direct {p1}, Ling/galgaev/quran/First_SlidingTabs_Fragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->slide_mainFragment:Ling/galgaev/quran/First_SlidingTabs_Fragment;

    .line 192
    :goto_1
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->perviiPusk()V

    .line 197
    new-instance p1, Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogGoTo;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->dlgGoTo:Landroidx/appcompat/app/AppCompatDialogFragment;

    .line 203
    invoke-virtual {p0}, Ling/galgaev/quran/First_Main_Activity;->getExternalStorageFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_4

    .line 204
    invoke-virtual {p0}, Ling/galgaev/quran/First_Main_Activity;->requestMultiplePermissions()V

    .line 207
    :cond_4
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->setDefaultBookCheckedInNavigationMenu()V

    .line 209
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Ling/galgaev/quran/ScreenStateService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 210
    invoke-virtual {p0, p1}, Ling/galgaev/quran/First_Main_Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .line 426
    iput-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->optionsMenu:Landroid/view/Menu;

    .line 427
    invoke-virtual {p0}, Ling/galgaev/quran/First_Main_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0009

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    if-eqz p1, :cond_3

    const v0, 0x7f0901bc

    .line 431
    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "main_Quran_Mode"

    const-string v3, "ing.galgaev.quran_preferences"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_Quran_Zubri"

    .line 433
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const v0, 0x7f0901b9

    goto :goto_0

    :cond_0
    const-string v2, "pref_Quran_Visual"

    .line 435
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const v0, 0x7f0901bb

    goto :goto_0

    :cond_1
    const-string v2, "pref_QuranPapper"

    .line 437
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const v0, 0x7f0901ba

    .line 441
    :cond_2
    :goto_0
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x7f08017a

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 444
    :cond_3
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onDestroy()V
    .locals 2

    .line 846
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    const-string v0, "myLogs"

    const-string v1, "onDestroy First_SlidingTabsFragment"

    .line 847
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 452
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f09013e

    if-eq v0, v1, :cond_1

    const v1, 0x7f090148

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    const-string v2, "theme_ver"

    const v3, 0x7f08017a

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    .line 508
    :pswitch_0
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 510
    invoke-virtual {p0}, Ling/galgaev/quran/First_Main_Activity;->recreate()V

    goto :goto_0

    .line 518
    :pswitch_1
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 521
    invoke-virtual {p0}, Ling/galgaev/quran/First_Main_Activity;->recreate()V

    goto :goto_0

    :pswitch_2
    const-string v0, "ing.galgaev.quran_preferences"

    .line 482
    invoke-direct {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->setMainQuranMode(Ljava/lang/String;)V

    .line 483
    invoke-interface {p1, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    :pswitch_3
    const-string v0, "pref_Quran_Visual"

    .line 497
    invoke-direct {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->setMainQuranMode(Ljava/lang/String;)V

    .line 498
    invoke-interface {p1, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    :pswitch_4
    const-string v0, "pref_QuranPapper"

    .line 492
    invoke-direct {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->setMainQuranMode(Ljava/lang/String;)V

    .line 493
    invoke-interface {p1, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    :pswitch_5
    const-string v0, "pref_Quran_Zubri"

    .line 487
    invoke-direct {p0, v0}, Ling/galgaev/quran/First_Main_Activity;->setMainQuranMode(Ljava/lang/String;)V

    .line 488
    invoke-interface {p1, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    .line 538
    :pswitch_6
    invoke-direct {p0}, Ling/galgaev/quran/First_Main_Activity;->openHelp()V

    goto :goto_0

    .line 466
    :pswitch_7
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "SuraNumber"

    .line 467
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 468
    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->dlgGoTo:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AppCompatDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 470
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->dlgGoTo:Landroidx/appcompat/app/AppCompatDialogFragment;

    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v2, "dlgGoTo"

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AppCompatDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_0

    .line 474
    :cond_0
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    goto :goto_0

    .line 478
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setIntent(Landroid/content/Intent;)Landroid/view/MenuItem;

    .line 587
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x7f09012e
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7f0901b9
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onPause()V
    .locals 2

    .line 655
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->removeDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    .line 656
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 649
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 650
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v1, p0, Ling/galgaev/quran/First_Main_Activity;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->addDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 645
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method public requestMultiplePermissions()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.permission.RECORD_AUDIO"

    aput-object v2, v0, v1

    const/16 v1, 0xc8

    .line 231
    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V
    .locals 2

    const/4 v0, 0x0

    .line 407
    iput-boolean v0, p0, Ling/galgaev/quran/First_Main_Activity;->isMainPage:Z

    .line 409
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_Frag"

    .line 410
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 411
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 413
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    invoke-direct {p0, p1}, Ling/galgaev/quran/First_Main_Activity;->updateLogo(Ljava/lang/CharSequence;)V

    .line 414
    iget-object p1, p0, Ling/galgaev/quran/First_Main_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const v0, 0x7f0900f2

    const-string v1, "MainActivity"

    .line 415
    invoke-virtual {p1, v0, p2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 417
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method public showStarsFragment()V
    .locals 2

    .line 853
    new-instance v0, Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-direct {v0}, Ling/galgaev/quran/tab_frags/StarsChooser;-><init>()V

    const-string v1, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/First_Main_Activity;->setNewFragment(Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method private updateLogo(Ljava/lang/CharSequence;)V
    .locals 4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "toolbar_logo"
    const-string v2, "id"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :cond_end
    const-string v1, "\u0418\u0441\u043b\u0430\u043c"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_hide
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    iget-object v0, p0, Ling/galgaev/quran/First_Main_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;
    const-string v1, ""
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V
    goto :cond_end
    :cond_hide
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :cond_end
    return-void
.end method
