.class public Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "KrepostAddDuaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$SeparatorViewHolder;,
        Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final TYPE_DUA:I = 0x0

.field private static final TYPE_SEPARATOR:I = 0x1


# instance fields
.field public containsSeparatorFuture:Z

.field public containsSeparatorOverdue:Z

.field public containsSeparatorToday:Z

.field public containsSeparatorTomorrow:Z

.field ctx:Landroid/content/Context;

.field public db_add_dua:Ling/galgaev/quran/database/DB_Dua_Add;

.field items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/intrface/ItemDua;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 56
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->ctx:Landroid/content/Context;

    .line 57
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    .line 58
    new-instance p1, Ling/galgaev/quran/database/DB_Dua_Add;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Ling/galgaev/quran/database/DB_Dua_Add;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->db_add_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    .line 59
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addDuasFromDB()V

    return-void
.end method

.method public static openAzkarMoreAct(Landroid/content/Context;I)V
    .locals 2

    .line 191
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 192
    const-class v1, Ling/galgaev/quran/activity/Krepost_UserContentActivity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "page"

    .line 193
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 195
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static openAzkarMoreMiniList(Landroid/content/Context;)V
    .locals 3

    .line 200
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 201
    const-class v1, Ling/galgaev/quran/activity/Frag_One_Box_Mini;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 202
    sget-object v1, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->CONTENT_VERSION:Ljava/lang/String;

    const-string v2, "pref_addua"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 204
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public addDua(Ling/galgaev/quran/objects/ModelDua;Z)V
    .locals 10

    const/4 v0, 0x0

    .line 416
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result v1

    const/4 v2, -0x1

    if-ge v0, v1, :cond_1

    .line 417
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object v1

    invoke-interface {v1}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 418
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelDua;

    .line 419
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v3

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 427
    :goto_1
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    .line 428
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 429
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v3, 0x6

    .line 431
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/util/Calendar;->get(I)I

    move-result v7

    const/4 v8, 0x1

    if-ge v4, v7, :cond_2

    const v1, 0x7f1001ae

    .line 432
    invoke-virtual {p1, v1}, Ling/galgaev/quran/objects/ModelDua;->setDateStatus(I)V

    .line 433
    iget-boolean v3, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorOverdue:Z

    if-nez v3, :cond_5

    .line 434
    iput-boolean v8, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorOverdue:Z

    .line 435
    new-instance v3, Ling/galgaev/quran/objects/ModelDuaSeparator;

    invoke-direct {v3, v1}, Ling/galgaev/quran/objects/ModelDuaSeparator;-><init>(I)V

    goto :goto_2

    .line 437
    :cond_2
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/util/Calendar;->get(I)I

    move-result v7

    if-ne v4, v7, :cond_3

    const v1, 0x7f1001af

    .line 438
    invoke-virtual {p1, v1}, Ling/galgaev/quran/objects/ModelDua;->setDateStatus(I)V

    .line 439
    iget-boolean v3, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorToday:Z

    if-nez v3, :cond_5

    .line 440
    iput-boolean v8, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorToday:Z

    .line 441
    new-instance v3, Ling/galgaev/quran/objects/ModelDuaSeparator;

    invoke-direct {v3, v1}, Ling/galgaev/quran/objects/ModelDuaSeparator;-><init>(I)V

    goto :goto_2

    .line 443
    :cond_3
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/util/Calendar;->get(I)I

    move-result v7

    add-int/2addr v7, v8

    const v9, 0x7f1001b0

    if-ne v4, v7, :cond_4

    .line 444
    invoke-virtual {p1, v9}, Ling/galgaev/quran/objects/ModelDua;->setDateStatus(I)V

    .line 445
    iget-boolean v1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorTomorrow:Z

    if-nez v1, :cond_5

    .line 446
    iput-boolean v8, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorTomorrow:Z

    .line 447
    new-instance v3, Ling/galgaev/quran/objects/ModelDuaSeparator;

    invoke-direct {v3, v9}, Ling/galgaev/quran/objects/ModelDuaSeparator;-><init>(I)V

    goto :goto_2

    .line 449
    :cond_4
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    add-int/2addr v3, v8

    if-le v1, v3, :cond_5

    .line 450
    invoke-virtual {p1, v9}, Ling/galgaev/quran/objects/ModelDua;->setDateStatus(I)V

    .line 451
    iget-boolean v1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorFuture:Z

    if-nez v1, :cond_5

    .line 452
    iput-boolean v8, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorFuture:Z

    .line 453
    new-instance v3, Ling/galgaev/quran/objects/ModelDuaSeparator;

    const v1, 0x7f1001ac

    invoke-direct {v3, v1}, Ling/galgaev/quran/objects/ModelDuaSeparator;-><init>(I)V

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    :goto_2
    if-eq v0, v2, :cond_9

    add-int/lit8 v1, v0, -0x1

    .line 461
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object v1

    invoke-interface {v1}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result v1

    if-nez v1, :cond_7

    add-int/lit8 v1, v0, -0x2

    if-ltz v1, :cond_6

    .line 462
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object v2

    invoke-interface {v2}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 463
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelDua;

    .line 464
    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelDua;->getDateStatus()I

    move-result v1

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getDateStatus()I

    move-result v2

    if-ne v1, v2, :cond_7

    goto :goto_3

    :cond_6
    if-gez v1, :cond_7

    .line 467
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v1

    cmp-long v4, v1, v5

    if-nez v4, :cond_7

    :goto_3
    add-int/lit8 v0, v0, -0x1

    :cond_7
    if-eqz v3, :cond_8

    add-int/lit8 v1, v0, -0x1

    .line 473
    invoke-virtual {p0, v1, v3}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addItem(ILing/galgaev/quran/intrface/ItemDua;)V

    .line 476
    :cond_8
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addItem(ILing/galgaev/quran/intrface/ItemDua;)V

    goto :goto_4

    :cond_9
    if-eqz v3, :cond_a

    .line 479
    invoke-virtual {p0, v3}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addItem(Ling/galgaev/quran/intrface/ItemDua;)V

    .line 481
    :cond_a
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addItem(Ling/galgaev/quran/intrface/ItemDua;)V

    :goto_4
    if-eqz p2, :cond_b

    .line 485
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->db_add_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/database/DB_Dua_Add;->saveDua(Ling/galgaev/quran/objects/ModelDua;)V

    :cond_b
    return-void
.end method

.method public addDuasFromDB()V
    .locals 7

    .line 508
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "addDuasFromDB"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 510
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->db_add_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    invoke-virtual {v2}, Ling/galgaev/quran/database/DB_Dua_Add;->query()Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x1

    .line 513
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v3, v6

    .line 514
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const-string v4, "dua_status = ? OR dua_status = ?"

    const-string v5, "date"

    .line 510
    invoke-virtual {v2, v4, v3, v5}, Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;->getAllDua(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v2, 0x0

    .line 516
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 517
    sget-object v3, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 518
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/objects/ModelDua;

    invoke-virtual {p0, v3, v6}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addDua(Ling/galgaev/quran/objects/ModelDua;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addItem(ILing/galgaev/quran/intrface/ItemDua;)V
    .locals 1

    .line 316
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 317
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->notifyItemInserted(I)V

    return-void
.end method

.method public addItem(Ling/galgaev/quran/intrface/ItemDua;)V
    .locals 1

    .line 311
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 312
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->notifyItemInserted(I)V

    return-void
.end method

.method public checkSeparators(I)V
    .locals 1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 354
    :pswitch_1
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorTomorrow:Z

    goto :goto_0

    .line 351
    :pswitch_2
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorToday:Z

    goto :goto_0

    .line 348
    :pswitch_3
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorOverdue:Z

    goto :goto_0

    .line 357
    :pswitch_4
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorFuture:Z

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f1001ac
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public findDuas(Ljava/lang/String;)V
    .locals 5

    .line 493
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->removeAllItems()V

    .line 494
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 495
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->db_add_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    invoke-virtual {v1}, Ling/galgaev/quran/database/DB_Dua_Add;->query()Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "%"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    .line 497
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, p1

    .line 498
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x2

    aput-object p1, v2, v4

    const-string p1, "title LIKE ? AND dua_status = ? OR dua_status = ?"

    const-string v4, "date"

    .line 495
    invoke-virtual {v1, p1, v2, v4}, Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;->getAllDua(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    .line 500
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 501
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Title = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/ModelDua;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelDua;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "data"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelDua;

    invoke-virtual {p0, v1, v3}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addDua(Ling/galgaev/quran/objects/ModelDua;Z)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getItem(I)Ling/galgaev/quran/intrface/ItemDua;
    .locals 1

    .line 307
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/intrface/ItemDua;

    return-object p1
.end method

.method public getItemCount()I
    .locals 1

    .line 380
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 0

    .line 210
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object p1

    invoke-interface {p1}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public moveDua(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 3

    .line 524
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "A \u043f\u0435\u0440\u0435\u043d\u043e\u0441\u0438\u0442\u044c \u0442\u043e \u043d\u0435\u043a\u0443\u0434\u0430 :)"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/Notif/Notif_Scheduler;->removeAlarmTaskReminder(Landroid/content/Context;J)V

    return-void
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 9

    .line 89
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/intrface/ItemDua;

    .line 90
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 93
    invoke-interface {p2}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 94
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 95
    check-cast p2, Ling/galgaev/quran/objects/ModelDua;

    .line 96
    check-cast p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;

    .line 98
    iget-object v1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->itemView:Landroid/view/View;

    .line 101
    iget-object v3, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelDua;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_0

    .line 103
    iget-object v3, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->date:Landroid/widget/TextView;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v7

    invoke-static {v7, v8}, Ling/galgaev/quran/common/UtilsTime;->getFullDate(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 105
    :cond_0
    iget-object v3, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->date:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const/4 v3, 0x0

    .line 108
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 109
    iget-object v3, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->priority:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 111
    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v2

    cmp-long v4, v2, v5

    if-eqz v4, :cond_1

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v2

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    const v2, 0x7f060087

    .line 112
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    :cond_1
    const v2, 0x7f060088

    .line 114
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 117
    :goto_1
    iget-object v2, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->title:Landroid/widget/TextView;

    const v3, 0x7f0600ce

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    iget-object v2, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->date:Landroid/widget/TextView;

    const v3, 0x7f0600e2

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    iget-object v2, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->priority:Landroid/widget/ImageView;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelDua;->getPriorityColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 120
    iget-object v0, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->priority:Landroid/widget/ImageView;

    const v2, 0x7f08016a

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 122
    new-instance v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$1;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$1;-><init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    new-instance v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;-><init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 146
    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->priority:Landroid/widget/ImageView;

    new-instance v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$3;

    invoke-direct {v0, p0, p2}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$3;-><init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;Ling/galgaev/quran/objects/ModelDua;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 179
    :cond_2
    check-cast p2, Ling/galgaev/quran/objects/ModelDuaSeparator;

    .line 180
    check-cast p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$SeparatorViewHolder;

    .line 182
    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$SeparatorViewHolder;->type:Landroid/widget/TextView;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelDuaSeparator;->getType()I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 8

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    const/4 v1, 0x1

    if-eq p2, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 77
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0c00e2

    .line 78
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090363

    .line 79
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 81
    new-instance v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$SeparatorViewHolder;

    invoke-direct {v0, p0, p1, p2}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$SeparatorViewHolder;-><init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;Landroid/view/View;Landroid/widget/TextView;)V

    return-object v0

    .line 69
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0c00e1

    .line 70
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    const p1, 0x7f09036a

    .line 71
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/widget/TextView;

    const p1, 0x7f090369

    .line 72
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroid/widget/TextView;

    const p1, 0x7f0900cb

    .line 73
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Landroid/widget/ImageView;

    .line 75
    new-instance p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;-><init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    return-object p1
.end method

.method public removeAllItems()V
    .locals 1

    .line 364
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 365
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    .line 366
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->notifyDataSetChanged()V

    const/4 v0, 0x0

    .line 368
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorOverdue:Z

    .line 369
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorToday:Z

    .line 370
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorTomorrow:Z

    .line 371
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->containsSeparatorFuture:Z

    :cond_0
    return-void
.end method

.method public removeDuaDialog(I)V
    .locals 9

    .line 219
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1000f4

    .line 221
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 223
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object v1

    .line 225
    invoke-interface {v1}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 227
    check-cast v1, Ling/galgaev/quran/objects/ModelDua;

    .line 229
    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v6

    const/4 v1, 0x1

    new-array v5, v1, [Z

    const/4 v1, 0x0

    aput-boolean v1, v5, v1

    const v1, 0x7f1000f2

    .line 232
    new-instance v8, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    move-object v2, v8

    move-object v3, p0

    move v4, p1

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;-><init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;I[ZJ)V

    invoke-virtual {v0, v1, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f1000ed

    .line 276
    new-instance v1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$5;

    invoke-direct {v1, p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$5;-><init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 285
    :cond_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public removeItem(I)V
    .locals 2

    if-ltz p1, :cond_1

    .line 321
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-gt p1, v0, :cond_1

    .line 322
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 323
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->notifyItemRemoved(I)V

    add-int/lit8 v0, p1, -0x1

    if-ltz v0, :cond_0

    .line 325
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt p1, v1, :cond_0

    .line 326
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object p1

    invoke-interface {p1}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object p1

    invoke-interface {p1}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result p1

    if-nez p1, :cond_1

    .line 327
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ModelDuaSeparator;

    .line 328
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDuaSeparator;->getType()I

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->checkSeparators(I)V

    .line 329
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 330
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->notifyItemRemoved(I)V

    goto :goto_0

    .line 332
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_1

    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object p1

    invoke-interface {p1}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result p1

    if-nez p1, :cond_1

    .line 333
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ModelDuaSeparator;

    .line 334
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDuaSeparator;->getType()I

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->checkSeparators(I)V

    .line 336
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 337
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 338
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->notifyItemRemoved(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public showDuaEditDialog(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 2

    .line 289
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->newInstance(Ling/galgaev/quran/objects/ModelDua;)Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    move-result-object p1

    .line 290
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->ctx:Landroid/content/Context;

    check-cast v0, Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const-string v1, "DialogDuaAddingOne"

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public updateDB(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 1

    .line 384
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->db_add_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Dua_Add;->update()Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->dua(Ling/galgaev/quran/objects/ModelDua;)V

    return-void
.end method

.method public updateDua(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 295
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItemCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 296
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object v2

    invoke-interface {v2}, Ling/galgaev/quran/intrface/ItemDua;->isDua()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 297
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemDua;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/ModelDua;

    .line 298
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v3

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v5

    cmp-long v2, v3, v5

    if-nez v2, :cond_0

    .line 299
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->removeItem(I)V

    .line 300
    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addDua(Ling/galgaev/quran/objects/ModelDua;Z)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
