.class public LB/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;
.implements LE0/j;
.implements LC/c;
.implements Lf3/b;
.implements Lk3/b;
.implements Lj3/f;


# instance fields
.field public final synthetic I:I

.field public J:Ljava/lang/Object;

.field public K:Ljava/lang/Object;

.field public L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(CI)V
    .locals 0

    .line 1
    iput p2, p0, LB/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/16 v0, 0x17

    iput v0, p0, LB/d;->I:I

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 240
    new-instance v0, LO/u;

    invoke-direct {v0, p1}, LO/u;-><init>(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 241
    :goto_0
    iput-object v0, p0, LB/d;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(IB)V
    .locals 1

    const/16 p2, 0x17

    const/16 v0, 0x14

    iput p1, p0, LB/d;->I:I

    sparse-switch p1, :sswitch_data_0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object p2, LD0/m;->b:LD0/o;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    .line 9
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, LB/d;->K:Ljava/lang/Object;

    return-void

    .line 11
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance p1, Lj4/a;

    .line 13
    invoke-direct {p1, p2}, Lj4/a;-><init>(I)V

    .line 14
    iput-object p1, p0, LB/d;->L:Ljava/lang/Object;

    return-void

    .line 15
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance p1, LO/u;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, LO/u;-><init>(I)V

    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    .line 17
    sget-object p1, LO/T;->a:[J

    .line 18
    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    .line 19
    iput-object p1, p0, LB/d;->K:Ljava/lang/Object;

    .line 20
    new-instance p1, Lj4/a;

    .line 21
    invoke-direct {p1, p2}, Lj4/a;-><init>(I)V

    .line 22
    iput-object p1, p0, LB/d;->L:Ljava/lang/Object;

    return-void

    .line 23
    :sswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance p1, LC/f;

    invoke-direct {p1, v0}, LC/f;-><init>(I)V

    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    .line 25
    new-instance p1, LC/f;

    invoke-direct {p1, v0}, LC/f;-><init>(I)V

    iput-object p1, p0, LB/d;->K:Ljava/lang/Object;

    .line 26
    new-instance p1, LC/f;

    invoke-direct {p1, v0}, LC/f;-><init>(I)V

    iput-object p1, p0, LB/d;->L:Ljava/lang/Object;

    return-void

    .line 27
    :sswitch_3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    sget-object p1, LO/T;->a:[J

    .line 29
    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    .line 30
    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xd -> :sswitch_3
        0x10 -> :sswitch_2
        0x19 -> :sswitch_1
        0x1d -> :sswitch_0
    .end sparse-switch
.end method

.method public constructor <init>(LD/c;)V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, LB/d;->I:I

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LB/d;->K:Ljava/lang/Object;

    .line 33
    new-instance v0, Ljava/util/ArrayDeque;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, LB/d;->J:Ljava/lang/Object;

    .line 34
    iput-object p1, p0, LB/d;->L:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LI0/a;Lg4/a;Li2/d;Ljava/util/Set;)V
    .locals 7

    const/16 v0, 0x13

    iput v0, p0, LB/d;->I:I

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    iput-object p2, p0, LB/d;->J:Ljava/lang/Object;

    .line 232
    iput-object p1, p0, LB/d;->K:Ljava/lang/Object;

    .line 233
    iput-object p3, p0, LB/d;->L:Ljava/lang/Object;

    .line 234
    invoke-interface {p4}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 235
    :cond_0
    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [I

    .line 236
    new-instance v1, Ljava/lang/String;

    array-length p3, p2

    const/4 p4, 0x0

    invoke-direct {v1, p2, p4, p3}, Ljava/lang/String;-><init>([III)V

    .line 237
    new-instance v6, LZ4/u;

    const/4 p2, 0x1

    invoke-direct {v6, p2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    .line 238
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, LB/d;->x(Ljava/lang/CharSequence;IIIZLi2/n;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public constructor <init>(LK1/d;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v0, 0x5

    iput v0, v1, LB/d;->I:I

    .line 54
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, v1, LB/d;->L:Ljava/lang/Object;

    .line 57
    iput-object v2, v1, LB/d;->K:Ljava/lang/Object;

    .line 58
    iget-object v0, v2, LK1/d;->a:Landroid/content/Context;

    .line 59
    iget-object v3, v2, LK1/d;->m:Ljava/lang/String;

    .line 60
    new-instance v4, Landroid/app/Notification$Builder;

    invoke-direct {v4, v0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 61
    iput-object v4, v1, LB/d;->J:Ljava/lang/Object;

    .line 62
    iget-object v3, v2, LK1/d;->o:Landroid/app/Notification;

    .line 63
    iget-wide v5, v3, Landroid/app/Notification;->when:J

    invoke-virtual {v4, v5, v6}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object v0

    iget v5, v3, Landroid/app/Notification;->icon:I

    iget v6, v3, Landroid/app/Notification;->iconLevel:I

    .line 64
    invoke-virtual {v0, v5, v6}, Landroid/app/Notification$Builder;->setSmallIcon(II)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v5, v3, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 65
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v5, v3, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    const/4 v6, 0x0

    .line 66
    invoke-virtual {v0, v5, v6}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v5, v3, Landroid/app/Notification;->vibrate:[J

    .line 67
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    move-result-object v0

    iget v5, v3, Landroid/app/Notification;->ledARGB:I

    iget v7, v3, Landroid/app/Notification;->ledOnMS:I

    iget v8, v3, Landroid/app/Notification;->ledOffMS:I

    .line 68
    invoke-virtual {v0, v5, v7, v8}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    move-result-object v0

    iget v5, v3, Landroid/app/Notification;->flags:I

    const/4 v7, 0x2

    and-int/2addr v5, v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v5, :cond_0

    move v5, v9

    goto :goto_0

    :cond_0
    move v5, v8

    .line 69
    :goto_0
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    iget v5, v3, Landroid/app/Notification;->flags:I

    and-int/lit8 v5, v5, 0x8

    if-eqz v5, :cond_1

    move v5, v9

    goto :goto_1

    :cond_1
    move v5, v8

    .line 70
    :goto_1
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    iget v5, v3, Landroid/app/Notification;->flags:I

    and-int/lit8 v5, v5, 0x10

    if-eqz v5, :cond_2

    move v5, v9

    goto :goto_2

    :cond_2
    move v5, v8

    .line 71
    :goto_2
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    iget v5, v3, Landroid/app/Notification;->defaults:I

    .line 72
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v5, v2, LK1/d;->e:Ljava/lang/CharSequence;

    .line 73
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v5, v2, LK1/d;->f:Ljava/lang/CharSequence;

    .line 74
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 75
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setContentInfo(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v5, v2, LK1/d;->g:Landroid/app/PendingIntent;

    .line 76
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v5, v3, Landroid/app/Notification;->deleteIntent:Landroid/app/PendingIntent;

    .line 77
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget v5, v3, Landroid/app/Notification;->flags:I

    and-int/lit16 v5, v5, 0x80

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    move v9, v8

    .line 78
    :goto_3
    invoke-virtual {v0, v6, v9}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 79
    invoke-virtual {v0, v8}, Landroid/app/Notification$Builder;->setNumber(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 80
    invoke-virtual {v0, v8, v8, v8}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 81
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 82
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 83
    invoke-virtual {v0, v8}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 84
    iget v4, v2, LK1/d;->h:I

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    .line 85
    iget-object v0, v2, LK1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v9, "android.support.allowGeneratedReplies"

    const/16 v10, 0x1c

    if-eqz v0, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, LK1/c;

    .line 86
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 87
    iget-object v0, v11, LK1/c;->b:Landroidx/core/graphics/drawable/IconCompat;

    if-nez v0, :cond_4

    .line 88
    iget v0, v11, LK1/c;->e:I

    if-eqz v0, :cond_4

    .line 89
    invoke-static {v0}, Landroidx/core/graphics/drawable/IconCompat;->a(I)Landroidx/core/graphics/drawable/IconCompat;

    move-result-object v0

    iput-object v0, v11, LK1/c;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 90
    :cond_4
    iget-object v13, v11, LK1/c;->b:Landroidx/core/graphics/drawable/IconCompat;

    if-eqz v13, :cond_c

    .line 91
    iget v0, v13, Landroidx/core/graphics/drawable/IconCompat;->a:I

    const-string v14, "IconCompat"

    packed-switch v0, :pswitch_data_0

    .line 92
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unknown type"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    const/16 v0, 0x1e

    if-lt v12, v0, :cond_5

    .line 93
    invoke-virtual {v13}, Landroidx/core/graphics/drawable/IconCompat;->c()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, LO1/a;->a(Landroid/net/Uri;)Landroid/graphics/drawable/Icon;

    move-result-object v0

    goto/16 :goto_b

    .line 94
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Context is required to resolve the file uri of the icon: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    invoke-virtual {v13}, Landroidx/core/graphics/drawable/IconCompat;->c()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :pswitch_2
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    .line 97
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithAdaptiveBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v0

    goto/16 :goto_b

    .line 98
    :pswitch_3
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithContentUri(Ljava/lang/String;)Landroid/graphics/drawable/Icon;

    move-result-object v0

    goto/16 :goto_b

    .line 99
    :pswitch_4
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v0, [B

    iget v14, v13, Landroidx/core/graphics/drawable/IconCompat;->e:I

    iget v15, v13, Landroidx/core/graphics/drawable/IconCompat;->f:I

    invoke-static {v0, v14, v15}, Landroid/graphics/drawable/Icon;->createWithData([BII)Landroid/graphics/drawable/Icon;

    move-result-object v0

    goto/16 :goto_b

    :pswitch_5
    const/4 v15, -0x1

    if-ne v0, v15, :cond_7

    .line 100
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 101
    const-string v15, "Unable to get icon package"

    if-lt v12, v10, :cond_6

    .line 102
    invoke-static {v0}, LK1/e;->g(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 103
    :cond_6
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v10, "getResPackage"

    invoke-virtual {v5, v10, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_a

    :catch_0
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    goto :goto_7

    :catch_2
    move-exception v0

    goto :goto_8

    .line 104
    :goto_5
    invoke-static {v14, v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_6
    move-object v0, v6

    goto :goto_a

    .line 105
    :goto_7
    invoke-static {v14, v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6

    .line 106
    :goto_8
    invoke-static {v14, v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6

    :cond_7
    if-ne v0, v7, :cond_a

    .line 107
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->j:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_9

    .line 108
    :cond_8
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->j:Ljava/lang/String;

    goto :goto_a

    .line 109
    :cond_9
    :goto_9
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    const-string v5, ":"

    invoke-virtual {v0, v5, v15}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v8

    .line 110
    :goto_a
    iget v5, v13, Landroidx/core/graphics/drawable/IconCompat;->e:I

    invoke-static {v0, v5}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v0

    goto :goto_b

    .line 111
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "called getResPackage() on "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 112
    :pswitch_6
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v0

    .line 113
    :goto_b
    iget-object v5, v13, Landroidx/core/graphics/drawable/IconCompat;->g:Landroid/content/res/ColorStateList;

    if-eqz v5, :cond_b

    .line 114
    invoke-virtual {v0, v5}, Landroid/graphics/drawable/Icon;->setTintList(Landroid/content/res/ColorStateList;)Landroid/graphics/drawable/Icon;

    .line 115
    :cond_b
    iget-object v5, v13, Landroidx/core/graphics/drawable/IconCompat;->h:Landroid/graphics/PorterDuff$Mode;

    sget-object v10, Landroidx/core/graphics/drawable/IconCompat;->k:Landroid/graphics/PorterDuff$Mode;

    if-eq v5, v10, :cond_d

    .line 116
    invoke-virtual {v0, v5}, Landroid/graphics/drawable/Icon;->setTintMode(Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Icon;

    goto :goto_c

    .line 117
    :pswitch_7
    iget-object v0, v13, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/drawable/Icon;

    goto :goto_c

    :cond_c
    move-object v0, v6

    .line 118
    :cond_d
    :goto_c
    new-instance v5, Landroid/app/Notification$Action$Builder;

    iget-object v10, v11, LK1/c;->f:Ljava/lang/CharSequence;

    iget-object v13, v11, LK1/c;->g:Landroid/app/PendingIntent;

    invoke-direct {v5, v0, v10, v13}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 119
    iget-object v0, v11, LK1/c;->a:Landroid/os/Bundle;

    if-eqz v0, :cond_e

    .line 120
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10, v0}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    goto :goto_d

    .line 121
    :cond_e
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    .line 122
    :goto_d
    iget-boolean v0, v11, LK1/c;->c:Z

    invoke-virtual {v10, v9, v0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 123
    invoke-virtual {v5, v0}, Landroid/app/Notification$Action$Builder;->setAllowGeneratedReplies(Z)Landroid/app/Notification$Action$Builder;

    .line 124
    const-string v0, "android.support.action.semanticAction"

    invoke-virtual {v10, v0, v8}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const/16 v9, 0x1c

    if-lt v12, v9, :cond_f

    .line 125
    invoke-static {v5}, LK1/e;->q(Landroid/app/Notification$Action$Builder;)V

    :cond_f
    const/16 v9, 0x1d

    if-lt v12, v9, :cond_10

    .line 126
    invoke-static {v5}, LK1/f;->k(Landroid/app/Notification$Action$Builder;)V

    :cond_10
    const/16 v0, 0x1f

    if-lt v12, v0, :cond_11

    .line 127
    invoke-static {v5}, LK1/g;->d(Landroid/app/Notification$Action$Builder;)V

    .line 128
    :cond_11
    const-string v0, "android.support.action.showsUserInterface"

    iget-boolean v9, v11, LK1/c;->d:Z

    invoke-virtual {v10, v0, v9}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 129
    invoke-virtual {v5, v10}, Landroid/app/Notification$Action$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Action$Builder;

    .line 130
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    .line 131
    iget-object v5, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v5, Landroid/app/Notification$Builder;

    invoke-virtual {v5, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    goto/16 :goto_4

    .line 132
    :cond_12
    iget-object v0, v2, LK1/d;->l:Landroid/os/Bundle;

    if-eqz v0, :cond_13

    .line 133
    iget-object v4, v1, LB/d;->L:Ljava/lang/Object;

    check-cast v4, Landroid/os/Bundle;

    invoke-virtual {v4, v0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 134
    :cond_13
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 135
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    iget-boolean v5, v2, LK1/d;->i:Z

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 136
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    iget-boolean v5, v2, LK1/d;->k:Z

    .line 137
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    .line 138
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    .line 139
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 140
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    .line 141
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setSortKey(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 142
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    .line 143
    invoke-virtual {v4, v8}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    .line 144
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    .line 145
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 146
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    .line 147
    invoke-virtual {v4, v8}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 148
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    .line 149
    invoke-virtual {v4, v8}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 150
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    .line 151
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setPublicVersion(Landroid/app/Notification;)Landroid/app/Notification$Builder;

    .line 152
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/app/Notification$Builder;

    iget-object v5, v3, Landroid/app/Notification;->sound:Landroid/net/Uri;

    iget-object v3, v3, Landroid/app/Notification;->audioAttributes:Landroid/media/AudioAttributes;

    .line 153
    invoke-virtual {v4, v5, v3}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)Landroid/app/Notification$Builder;

    .line 154
    iget-object v3, v2, LK1/d;->p:Ljava/util/ArrayList;

    iget-object v4, v2, LK1/d;->c:Ljava/util/ArrayList;

    const/16 v5, 0x1c

    if-ge v0, v5, :cond_18

    if-nez v4, :cond_14

    move-object v0, v6

    goto :goto_e

    .line 155
    :cond_14
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 156
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_17

    :goto_e
    if-nez v0, :cond_15

    goto :goto_f

    :cond_15
    if-nez v3, :cond_16

    move-object v3, v0

    goto :goto_f

    .line 157
    :cond_16
    new-instance v5, LO/g;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v10

    add-int/2addr v10, v7

    invoke-direct {v5, v10}, LO/g;-><init>(I)V

    .line 158
    invoke-virtual {v5, v0}, LO/g;->addAll(Ljava/util/Collection;)Z

    .line 159
    invoke-virtual {v5, v3}, LO/g;->addAll(Ljava/util/Collection;)Z

    .line 160
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_f

    .line 161
    :cond_17
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 162
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_18
    :goto_f
    if-eqz v3, :cond_19

    .line 164
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    .line 165
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 166
    iget-object v5, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v5, Landroid/app/Notification$Builder;

    .line 167
    invoke-virtual {v5, v3}, Landroid/app/Notification$Builder;->addPerson(Ljava/lang/String;)Landroid/app/Notification$Builder;

    goto :goto_10

    .line 168
    :cond_19
    iget-object v0, v2, LK1/d;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_21

    .line 169
    iget-object v3, v2, LK1/d;->l:Landroid/os/Bundle;

    if-nez v3, :cond_1a

    .line 170
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    iput-object v3, v2, LK1/d;->l:Landroid/os/Bundle;

    .line 171
    :cond_1a
    iget-object v3, v2, LK1/d;->l:Landroid/os/Bundle;

    .line 172
    const-string v5, "android.car.EXTENSIONS"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    if-nez v3, :cond_1b

    .line 173
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 174
    :cond_1b
    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7, v3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 175
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    move v11, v8

    .line 176
    :goto_11
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v11, v12, :cond_1f

    .line 177
    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    .line 178
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LK1/c;

    .line 179
    new-instance v14, Landroid/os/Bundle;

    invoke-direct {v14}, Landroid/os/Bundle;-><init>()V

    .line 180
    iget-object v15, v13, LK1/c;->b:Landroidx/core/graphics/drawable/IconCompat;

    if-nez v15, :cond_1c

    .line 181
    iget v15, v13, LK1/c;->e:I

    if-eqz v15, :cond_1c

    .line 182
    invoke-static {v15}, Landroidx/core/graphics/drawable/IconCompat;->a(I)Landroidx/core/graphics/drawable/IconCompat;

    move-result-object v15

    iput-object v15, v13, LK1/c;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 183
    :cond_1c
    iget-object v15, v13, LK1/c;->b:Landroidx/core/graphics/drawable/IconCompat;

    if-eqz v15, :cond_1d

    .line 184
    invoke-virtual {v15}, Landroidx/core/graphics/drawable/IconCompat;->b()I

    move-result v15

    goto :goto_12

    :cond_1d
    move v15, v8

    :goto_12
    const-string v8, "icon"

    invoke-virtual {v14, v8, v15}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 185
    const-string v8, "title"

    iget-object v15, v13, LK1/c;->f:Ljava/lang/CharSequence;

    invoke-virtual {v14, v8, v15}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 186
    const-string v8, "actionIntent"

    iget-object v15, v13, LK1/c;->g:Landroid/app/PendingIntent;

    invoke-virtual {v14, v8, v15}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 187
    iget-object v8, v13, LK1/c;->a:Landroid/os/Bundle;

    if-eqz v8, :cond_1e

    .line 188
    new-instance v15, Landroid/os/Bundle;

    invoke-direct {v15, v8}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    goto :goto_13

    .line 189
    :cond_1e
    new-instance v15, Landroid/os/Bundle;

    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    .line 190
    :goto_13
    iget-boolean v8, v13, LK1/c;->c:Z

    invoke-virtual {v15, v9, v8}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 191
    const-string v8, "extras"

    invoke-virtual {v14, v8, v15}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 192
    const-string v8, "remoteInputs"

    invoke-virtual {v14, v8, v6}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    .line 193
    const-string v8, "showsUserInterface"

    iget-boolean v13, v13, LK1/c;->d:Z

    invoke-virtual {v14, v8, v13}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 194
    const-string v8, "semanticAction"

    const/4 v13, 0x0

    invoke-virtual {v14, v8, v13}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 195
    invoke-virtual {v10, v12, v14}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    add-int/lit8 v11, v11, 0x1

    const/4 v8, 0x0

    goto :goto_11

    .line 196
    :cond_1f
    const-string v0, "invisible_actions"

    invoke-virtual {v3, v0, v10}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 197
    invoke-virtual {v7, v0, v10}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 198
    iget-object v0, v2, LK1/d;->l:Landroid/os/Bundle;

    if-nez v0, :cond_20

    .line 199
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, v2, LK1/d;->l:Landroid/os/Bundle;

    .line 200
    :cond_20
    iget-object v0, v2, LK1/d;->l:Landroid/os/Bundle;

    .line 201
    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 202
    iget-object v0, v1, LB/d;->L:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    invoke-virtual {v0, v5, v7}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 203
    :cond_21
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 204
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/app/Notification$Builder;

    iget-object v5, v2, LK1/d;->l:Landroid/os/Bundle;

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    .line 205
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/app/Notification$Builder;

    .line 206
    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setRemoteInputHistory([Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 207
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/app/Notification$Builder;

    const/4 v5, 0x0

    .line 208
    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setBadgeIconType(I)Landroid/app/Notification$Builder;

    .line 209
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/app/Notification$Builder;

    .line 210
    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setSettingsText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 211
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/app/Notification$Builder;

    .line 212
    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setShortcutId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 213
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/app/Notification$Builder;

    const-wide/16 v7, 0x0

    .line 214
    invoke-virtual {v3, v7, v8}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    .line 215
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/app/Notification$Builder;

    const/4 v5, 0x0

    .line 216
    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setGroupAlertBehavior(I)Landroid/app/Notification$Builder;

    .line 217
    iget-object v3, v2, LK1/d;->m:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_22

    .line 218
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/app/Notification$Builder;

    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 219
    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 220
    invoke-virtual {v3, v5, v5, v5}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 221
    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    :cond_22
    const/16 v3, 0x1c

    if-lt v0, v3, :cond_23

    .line 222
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_24

    :cond_23
    const/16 v3, 0x1d

    goto :goto_14

    :cond_24
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 223
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 224
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :goto_14
    if-lt v0, v3, :cond_25

    .line 225
    iget-object v0, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v0, Landroid/app/Notification$Builder;

    iget-boolean v2, v2, LK1/d;->n:Z

    invoke-static {v0, v2}, LK1/f;->i(Landroid/app/Notification$Builder;Z)V

    .line 226
    iget-object v0, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v0, Landroid/app/Notification$Builder;

    invoke-static {v0}, LK1/f;->j(Landroid/app/Notification$Builder;)V

    :cond_25
    return-void

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public constructor <init>(LQ0/b;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, LB/d;->I:I

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, LB/d;->L:Ljava/lang/Object;

    .line 45
    new-instance p1, LC/f;

    const/16 v0, 0x8

    invoke-direct {p1, v0, p0}, LC/f;-><init>(ILjava/lang/Object;)V

    .line 46
    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V
    .locals 1

    const/16 v0, 0x16

    iput v0, p0, LB/d;->I:I

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    .line 53
    iput-object p2, p0, LB/d;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Intent;)V
    .locals 2

    const/16 v0, 0x1c

    iput v0, p0, LB/d;->I:I

    .line 35
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object p1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object v0, p0, LB/d;->J:Ljava/lang/Object;

    .line 38
    iput-object v1, p0, LB/d;->K:Ljava/lang/Object;

    .line 39
    iput-object p1, p0, LB/d;->L:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 3

    const/16 v0, 0x1a

    iput v0, p0, LB/d;->I:I

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    .line 41
    sget-object v0, Lx4/e;->I:Lx4/e;

    new-instance v1, LH1/G;

    const/16 v2, 0x12

    invoke-direct {v1, v2, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1}, LP3/f5;->a(Lx4/e;LK4/a;)Lx4/d;

    move-result-object v0

    iput-object v0, p0, LB/d;->K:Ljava/lang/Object;

    .line 42
    new-instance v0, Lq3/i;

    invoke-direct {v0, p1}, Lq3/i;-><init>(Landroid/view/View;)V

    iput-object v0, p0, LB/d;->L:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p4, p0, LB/d;->I:I

    iput-object p1, p0, LB/d;->L:Ljava/lang/Object;

    iput-object p2, p0, LB/d;->J:Ljava/lang/Object;

    iput-object p3, p0, LB/d;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V
    .locals 0

    .line 3
    iput p4, p0, LB/d;->I:I

    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    iput-object p2, p0, LB/d;->K:Ljava/lang/Object;

    iput-object p3, p0, LB/d;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 1

    const/16 v0, 0xb

    iput v0, p0, LB/d;->I:I

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, LB/d;->K:Ljava/lang/Object;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, LB/d;->L:Ljava/lang/Object;

    .line 50
    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    const/16 v0, 0x8

    iput v0, p0, LB/d;->I:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LB/d;

    const/4 v1, 0x7

    const/4 v2, 0x0

    .line 5
    invoke-direct {v0, v2, v1}, LB/d;-><init>(CI)V

    .line 6
    iput-object v0, p0, LB/d;->K:Ljava/lang/Object;

    iput-object v0, p0, LB/d;->L:Ljava/lang/Object;

    iput-object p1, p0, LB/d;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lz/s;LH/k;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, LB/d;->I:I

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 228
    iput-object p1, p0, LB/d;->K:Ljava/lang/Object;

    .line 229
    iput-object p2, p0, LB/d;->J:Ljava/lang/Object;

    return-void
.end method

.method public static f(Landroid/text/Editable;Landroid/view/KeyEvent;Z)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getMetaState()I

    move-result p1

    invoke-static {p1}, Landroid/view/KeyEvent;->metaStateHasNoModifiers(I)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-static {p0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p1

    invoke-static {p0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    const/4 v2, -0x1

    if-eq p1, v2, :cond_6

    if-eq v1, v2, :cond_6

    if-eq p1, v1, :cond_1

    goto :goto_1

    :cond_1
    const-class v2, Li2/w;

    invoke-interface {p0, p1, v1, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Li2/w;

    if-eqz v1, :cond_6

    array-length v2, v1

    if-lez v2, :cond_6

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_6

    aget-object v4, v1, v3

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    if-eqz p2, :cond_2

    if-eq v5, p1, :cond_4

    :cond_2
    if-nez p2, :cond_3

    if-eq v4, p1, :cond_4

    :cond_3
    if-le p1, v5, :cond_5

    if-ge p1, v4, :cond_5

    :cond_4
    invoke-interface {p0, v5, v4}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    const/4 p0, 0x1

    return p0

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    :goto_1
    return v0
.end method

.method public static w(Landroid/content/Context;Landroid/util/AttributeSet;[II)LB/d;
    .locals 2

    new-instance v0, LB/d;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-direct {v0, p0, p1}, LB/d;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    return-object v0
.end method

.method public static y(LB/d;Lv1/F;LC3/b;Ljava/lang/Object;)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lv1/i;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, p1}, Lv1/i;-><init>(Lv1/F;)V

    iget-object p1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast p1, Lj4/a;

    monitor-enter p1

    if-nez p3, :cond_0

    :try_start_0
    iget-object p0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast p0, LO/L;

    new-instance p2, Lv1/h;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lv1/h;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0, p2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    iget-object p0, p0, LB/d;->J:Ljava/lang/Object;

    check-cast p0, LO/u;

    new-instance p2, Lv1/h;

    invoke-direct {p2, p3}, Lv1/h;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0, p2}, LO/u;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p1

    return-void

    :goto_1
    monitor-exit p1

    throw p0
.end method


# virtual methods
.method public A(Lv1/F;LC3/b;Lk0/f;LD4/c;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p4, Lv1/j;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lv1/j;

    iget v1, v0, Lv1/j;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv1/j;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv1/j;

    invoke-direct {v0, p0, p4}, Lv1/j;-><init>(LB/d;LD4/c;)V

    :goto_0
    iget-object p4, v0, Lv1/j;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lv1/j;->O:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lv1/j;->L:Lv1/i;

    invoke-static {p4}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p4}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p4, Lv1/i;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p4, p1}, Lv1/i;-><init>(Lv1/F;)V

    iget-object p1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast p1, Lj4/a;

    monitor-enter p1

    :try_start_0
    iget-object p2, p0, LB/d;->J:Ljava/lang/Object;

    check-cast p2, LO/u;

    invoke-virtual {p2, p4}, LO/u;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lv1/h;

    if-nez p2, :cond_3

    iget-object p2, p0, LB/d;->K:Ljava/lang/Object;

    check-cast p2, LO/L;

    invoke-virtual {p2, p4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lv1/h;

    goto :goto_1

    :catchall_0
    move-exception p2

    goto :goto_5

    :cond_3
    :goto_1
    if-eqz p2, :cond_4

    iget-object p2, p2, Lv1/h;->a:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p1

    return-object p2

    :cond_4
    monitor-exit p1

    iput-object p4, v0, Lv1/j;->L:Lv1/i;

    iput v3, v0, Lv1/j;->O:I

    invoke-virtual {p3, v0}, Lk0/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    move-object v4, p4

    move-object p4, p1

    move-object p1, v4

    :goto_2
    iget-object p2, p0, LB/d;->L:Ljava/lang/Object;

    check-cast p2, Lj4/a;

    monitor-enter p2

    if-nez p4, :cond_6

    :try_start_1
    iget-object p3, p0, LB/d;->K:Ljava/lang/Object;

    check-cast p3, LO/L;

    new-instance v0, Lv1/h;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lv1/h;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p3, p1, v0}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    :catchall_1
    move-exception p1

    goto :goto_4

    :cond_6
    iget-object p3, p0, LB/d;->J:Ljava/lang/Object;

    check-cast p3, LO/u;

    new-instance v0, Lv1/h;

    invoke-direct {v0, p4}, Lv1/h;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p3, p1, v0}, LO/u;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_3
    monitor-exit p2

    return-object p4

    :goto_4
    monitor-exit p2

    throw p1

    :goto_5
    monitor-exit p1

    throw p2
.end method

.method public B(Ljava/lang/Object;)V
    .locals 5

    invoke-static {}, LD0/m;->b()J

    move-result-wide v0

    sget-wide v2, LD0/p;->a:J

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    iput-object p1, p0, LB/d;->L:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v2, p0, LB/d;->K:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LD0/o;

    invoke-virtual {v3, v0, v1}, LD0/o;->a(J)I

    move-result v4

    if-gez v4, :cond_1

    iget-object v4, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3, v0, v1, p1}, LD0/o;->b(JLjava/lang/Object;)LD0/o;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    :goto_0
    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    :try_start_1
    iget-object v0, v3, LD0/o;->c:[Ljava/lang/Object;

    aput-object p1, v0, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    return-void

    :goto_1
    monitor-exit v2

    throw p1
.end method

.method public C(LO0/s;)V
    .locals 1

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iput-object p1, v0, LQ0/a;->c:LO0/s;

    return-void
.end method

.method public D(LD1/c;)V
    .locals 1

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iput-object p1, v0, LQ0/a;->a:LD1/c;

    return-void
.end method

.method public E(LR0/c;)V
    .locals 0

    iput-object p1, p0, LB/d;->K:Ljava/lang/Object;

    return-void
.end method

.method public F(LD1/m;)V
    .locals 1

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iput-object p1, v0, LQ0/a;->b:LD1/m;

    return-void
.end method

.method public G(J)V
    .locals 1

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iput-wide p1, v0, LQ0/a;->d:J

    return-void
.end method

.method public H()V
    .locals 4

    iget-object v0, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LO/L;

    iget-object v1, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_0

    iget-object v3, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v3, LK4/a;

    invoke-interface {v2, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public I(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3

    new-instance v0, LB/d;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LB/d;-><init>(CI)V

    iget-object v1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v1, LB/d;

    iput-object v0, v1, LB/d;->L:Ljava/lang/Object;

    iput-object v0, p0, LB/d;->L:Ljava/lang/Object;

    iput-object p1, v0, LB/d;->K:Ljava/lang/Object;

    iput-object p2, v0, LB/d;->J:Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    const-string v1, "bytes"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget v5, v0, LB/d;->I:I

    packed-switch v5, :pswitch_data_0

    move-object/from16 v5, p1

    check-cast v5, Landroid/database/sqlite/SQLiteDatabase;

    sget-object v6, Lj3/h;->M:La3/b;

    iget-object v6, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v6, Lj3/h;

    invoke-virtual {v6}, Lj3/h;->c()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7

    const-string v8, "PRAGMA page_count"

    invoke-virtual {v7, v8}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v7

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->simpleQueryForLong()J

    move-result-wide v7

    invoke-virtual {v6}, Lj3/h;->c()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v9

    const-string v10, "PRAGMA page_size"

    invoke-virtual {v9, v10}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v9

    invoke-virtual {v9}, Landroid/database/sqlite/SQLiteStatement;->simpleQueryForLong()J

    move-result-wide v9

    mul-long/2addr v9, v7

    iget-object v6, v6, Lj3/h;->L:Lj3/a;

    iget-wide v7, v6, Lj3/a;->a:J

    cmp-long v7, v9, v7

    if-ltz v7, :cond_0

    const-wide/16 v1, -0x1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    goto/16 :goto_5

    :cond_0
    iget-object v7, v0, LB/d;->K:Ljava/lang/Object;

    check-cast v7, Ld3/b;

    invoke-static {v5, v7}, Lj3/h;->d(Landroid/database/sqlite/SQLiteDatabase;Ld3/b;)Ljava/lang/Long;

    move-result-object v8

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    goto :goto_0

    :cond_1
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    const-string v9, "backend_name"

    iget-object v10, v7, Ld3/b;->a:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v7, Ld3/b;->c:La3/c;

    invoke-static {v9}, Lm3/a;->a(La3/c;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "priority"

    invoke-virtual {v8, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "next_request_ms"

    invoke-virtual {v8, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object v7, v7, Ld3/b;->b:[B

    if-eqz v7, :cond_2

    invoke-static {v7, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v7

    const-string v9, "extras"

    invoke-virtual {v8, v9, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string v7, "transport_contexts"

    invoke-virtual {v5, v7, v3, v8}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v7

    :goto_0
    iget-object v9, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v9, Ld3/a;

    iget-object v10, v9, Ld3/a;->c:Ld3/e;

    iget-object v11, v10, Ld3/e;->b:[B

    array-length v12, v11

    iget v6, v6, Lj3/a;->e:I

    if-gt v12, v6, :cond_3

    move v12, v4

    goto :goto_1

    :cond_3
    move v12, v2

    :goto_1
    new-instance v13, Landroid/content/ContentValues;

    invoke-direct {v13}, Landroid/content/ContentValues;-><init>()V

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const-string v8, "context_id"

    invoke-virtual {v13, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v7, "transport_name"

    iget-object v8, v9, Ld3/a;->a:Ljava/lang/String;

    invoke-virtual {v13, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v7, v9, Ld3/a;->d:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const-string v8, "timestamp_ms"

    invoke-virtual {v13, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-wide v7, v9, Ld3/a;->e:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const-string v8, "uptime_ms"

    invoke-virtual {v13, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object v7, v10, Ld3/e;->a:La3/b;

    iget-object v7, v7, La3/b;->a:Ljava/lang/String;

    const-string v8, "payload_encoding"

    invoke-virtual {v13, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "code"

    iget-object v8, v9, Ld3/a;->b:Ljava/lang/Integer;

    invoke-virtual {v13, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "num_attempts"

    invoke-virtual {v13, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    const-string v8, "inline"

    invoke-virtual {v13, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    if-eqz v12, :cond_4

    move-object v2, v11

    goto :goto_2

    :cond_4
    new-array v2, v2, [B

    :goto_2
    const-string v7, "payload"

    invoke-virtual {v13, v7, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    const-string v2, "events"

    invoke-virtual {v5, v2, v3, v13}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v7

    const-string v2, "event_id"

    if-nez v12, :cond_5

    array-length v10, v11

    int-to-double v12, v10

    int-to-double v14, v6

    div-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-int v10, v12

    move v12, v4

    :goto_3
    if-gt v12, v10, :cond_5

    add-int/lit8 v13, v12, -0x1

    mul-int/2addr v13, v6

    mul-int v14, v12, v6

    array-length v15, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v11, v13, v14}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v13

    new-instance v14, Landroid/content/ContentValues;

    invoke-direct {v14}, Landroid/content/ContentValues;-><init>()V

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v14, v2, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const-string v4, "sequence_num"

    invoke-virtual {v14, v4, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v14, v1, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    const-string v4, "event_payloads"

    invoke-virtual {v5, v4, v3, v14}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    const/4 v4, 0x1

    add-int/2addr v12, v4

    goto :goto_3

    :cond_5
    iget-object v1, v9, Ld3/a;->f:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v2, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const-string v10, "name"

    invoke-virtual {v6, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v9, "value"

    invoke-virtual {v6, v9, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "event_metadata"

    invoke-virtual {v5, v4, v3, v6}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto :goto_4

    :cond_6
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_5
    return-object v1

    :pswitch_0
    move-object/from16 v4, p1

    check-cast v4, Landroid/database/Cursor;

    sget-object v5, Lj3/h;->M:La3/b;

    :goto_6
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v4, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    const/4 v7, 0x7

    invoke-interface {v4, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    if-eqz v7, :cond_7

    const/4 v7, 0x1

    goto :goto_7

    :cond_7
    move v7, v2

    :goto_7
    new-instance v8, LP3/j5;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    iput-object v9, v8, LP3/j5;->N:Ljava/lang/Object;

    const/4 v9, 0x1

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_c

    iput-object v10, v8, LP3/j5;->K:Ljava/lang/Object;

    const/4 v10, 0x2

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iput-object v10, v8, LP3/j5;->I:Ljava/lang/Object;

    const/4 v10, 0x3

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iput-object v10, v8, LP3/j5;->J:Ljava/lang/Object;

    const/4 v10, 0x4

    if-eqz v7, :cond_9

    new-instance v7, Ld3/e;

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_8

    sget-object v10, Lj3/h;->M:La3/b;

    goto :goto_8

    :cond_8
    new-instance v11, La3/b;

    invoke-direct {v11, v10}, La3/b;-><init>(Ljava/lang/String;)V

    move-object v10, v11

    :goto_8
    const/4 v11, 0x5

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v11

    invoke-direct {v7, v10, v11}, Ld3/e;-><init>(La3/b;[B)V

    iput-object v7, v8, LP3/j5;->M:Ljava/lang/Object;

    goto :goto_a

    :cond_9
    new-instance v7, Ld3/e;

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_a

    sget-object v10, Lj3/h;->M:La3/b;

    goto :goto_9

    :cond_a
    new-instance v11, La3/b;

    invoke-direct {v11, v10}, La3/b;-><init>(Ljava/lang/String;)V

    move-object v10, v11

    :goto_9
    iget-object v11, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v11, Lj3/h;

    invoke-virtual {v11}, Lj3/h;->c()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v12

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v14

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v16

    const-string v15, "event_id = ?"

    const/16 v17, 0x0

    const-string v13, "event_payloads"

    const/16 v18, 0x0

    const-string v19, "sequence_num"

    invoke-virtual/range {v12 .. v19}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    sget-object v12, Lj3/e;->J:Lj3/e;

    invoke-static {v11, v12}, Lj3/h;->i(Landroid/database/Cursor;Lj3/f;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    invoke-direct {v7, v10, v11}, Ld3/e;-><init>(La3/b;[B)V

    iput-object v7, v8, LP3/j5;->M:Ljava/lang/Object;

    :goto_a
    const/4 v7, 0x6

    invoke-interface {v4, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v10

    if-nez v10, :cond_b

    invoke-interface {v4, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput-object v7, v8, LP3/j5;->L:Ljava/lang/Object;

    :cond_b
    invoke-virtual {v8}, LP3/j5;->c()Ld3/a;

    move-result-object v7

    new-instance v8, Lj3/b;

    iget-object v10, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v10, Ld3/b;

    invoke-direct {v8, v5, v6, v10, v7}, Lj3/b;-><init>(JLd3/b;Ld3/a;)V

    iget-object v5, v0, LB/d;->K:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    :cond_c
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Null transportName"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_d
    return-object v3

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_0
    .end packed-switch
.end method

.method public b(LI1/i;)Ljava/lang/Object;
    .locals 3

    new-instance v0, LB/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, LB/c;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    iget-object v2, p1, LI1/i;->c:LI1/m;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v0, v1}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_0
    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LB/e;

    iget-object v0, v0, LB/e;->I:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "HandlerScheduledFuture-"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/Callable;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public c(Lg1/I;Lg1/w;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    iget-object v0, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    iget-object v1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v1, LC/f;

    if-eqz p2, :cond_5

    const/4 v2, 0x1

    iget-object v3, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v3, LC/f;

    if-eq p2, v2, :cond_4

    const/4 v2, 0x2

    if-eq p2, v2, :cond_2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    iget-object p2, p1, Lg1/I;->O:Lg1/I;

    if-eqz p2, :cond_0

    invoke-virtual {v1, p1}, LC/f;->i(Lg1/I;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v3, p1}, LC/f;->i(Lg1/I;)V

    goto :goto_0

    :cond_1
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_2
    iget-object p2, p1, Lg1/I;->O:Lg1/I;

    if-eqz p2, :cond_3

    invoke-virtual {v1, p1}, LC/f;->i(Lg1/I;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v0, p1}, LC/f;->i(Lg1/I;)V

    goto :goto_0

    :cond_4
    invoke-virtual {v3, p1}, LC/f;->i(Lg1/I;)V

    invoke-virtual {v1, p1}, LC/f;->i(Lg1/I;)V

    goto :goto_0

    :cond_5
    invoke-virtual {v0, p1}, LC/f;->i(Lg1/I;)V

    invoke-virtual {v1, p1}, LC/f;->i(Lg1/I;)V

    :goto_0
    return-void
.end method

.method public d(Lg1/I;)Z
    .locals 4

    iget-object v0, p1, Lg1/I;->O:Lg1/I;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-object v3, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v3, LC/f;

    iget-object v3, v3, LC/f;->J:Ljava/lang/Object;

    check-cast v3, Lg1/C0;

    invoke-virtual {v3, p1}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v3, LC/f;

    iget-object v3, v3, LC/f;->J:Ljava/lang/Object;

    check-cast v3, Lg1/C0;

    invoke-virtual {v3, p1}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move p1, v1

    goto :goto_2

    :cond_2
    :goto_1
    move p1, v2

    :goto_2
    if-nez v0, :cond_3

    if-eqz p1, :cond_3

    move v1, v2

    :cond_3
    return v1
.end method

.method public e(LH/r;Ljava/util/Map$Entry;)V
    .locals 10

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, LH/r;

    iget-object v0, p1, LH/r;->f:Lz/f;

    iget-object v5, v0, Lz/f;->a:Landroid/util/Size;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH/d;

    iget v4, v0, LH/d;->c:I

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH/d;

    iget-object v6, v0, LH/d;->d:Landroid/graphics/Rect;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH/d;

    iget v7, v0, LH/d;->f:I

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LH/d;

    iget-boolean v8, p2, LH/d;->g:Z

    iget-boolean p1, p1, LH/r;->c:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, LB/d;->K:Ljava/lang/Object;

    check-cast p1, Lz/s;

    :goto_0
    move-object v9, p1

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    goto :goto_0

    :goto_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v2}, LH/r;->a()V

    iget-boolean p1, v2, LH/r;->j:Z

    const/4 p2, 0x1

    xor-int/2addr p1, p2

    const-string v0, "Consumer can only be linked once."

    invoke-static {v0, p1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-boolean p2, v2, LH/r;->j:Z

    iget-object v3, v2, LH/r;->l:LH/q;

    invoke-virtual {v3}, Lz/D;->c()LW3/a;

    move-result-object p1

    new-instance p2, LH/p;

    move-object v1, p2

    invoke-direct/range {v1 .. v9}, LH/p;-><init>(LH/r;LH/q;ILandroid/util/Size;Landroid/graphics/Rect;IZLz/s;)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v0

    invoke-static {p1, p2, v0}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    new-instance p2, Lq3/i;

    const/4 v0, 0x2

    invoke-direct {p2, v0, p0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v0

    new-instance v1, LC/g;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2, p2}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v1, v0}, LC/d;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public g()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeLast()Ljava/lang/Object;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public get()Ljava/lang/Object;
    .locals 10

    iget v0, p0, LB/d;->I:I

    sparse-switch v0, :sswitch_data_0

    iget-object v0, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LX3/a;

    iget-object v0, v0, LX3/a;->I:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v1, Lw4/a;

    invoke-interface {v1}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj3/c;

    iget-object v2, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v2, Lj4/a;

    invoke-virtual {v2}, Lj4/a;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li3/b;

    new-instance v3, Li3/d;

    invoke-direct {v3, v0, v1, v2}, Li3/d;-><init>(Landroid/content/Context;Lj3/c;Li3/b;)V

    return-object v3

    :sswitch_0
    new-instance v5, LN3/v;

    const/16 v0, 0xf

    invoke-direct {v5, v0}, LN3/v;-><init>(I)V

    new-instance v6, Lj4/a;

    const/16 v0, 0xe

    invoke-direct {v6, v0}, Lj4/a;-><init>(I)V

    iget-object v0, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LK/d;

    invoke-virtual {v0}, LK/d;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lh3/b;

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LP3/j5;

    invoke-virtual {v0}, LP3/j5;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Li3/g;

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LI0/a;

    invoke-virtual {v0}, LI0/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Li3/h;

    new-instance v0, Ld3/h;

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Ld3/h;-><init>(Ll3/a;Ll3/a;Lh3/b;Li3/g;Li3/h;)V

    return-object v0

    :sswitch_1
    invoke-static {}, LD0/m;->b()J

    move-result-wide v0

    sget-wide v2, LD0/p;->a:J

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v2, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD0/o;

    invoke-virtual {v2, v0, v1}, LD0/o;->a(J)I

    move-result v0

    if-ltz v0, :cond_1

    iget-object v1, v2, LD0/o;->c:[Ljava/lang/Object;

    aget-object v0, v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0xf -> :sswitch_0
    .end sparse-switch
.end method

.method public h()Ljava/lang/Object;
    .locals 10

    iget-object v0, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, Lh3/a;

    iget-object v1, v0, Lh3/a;->d:Lj3/c;

    check-cast v1, Lj3/h;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, LB/d;->K:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Ld3/b;

    iget-object v2, p0, LB/d;->L:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Ld3/a;

    const-string v2, "TransportRuntime."

    const-string v3, "SQLiteEventStore"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Storing event with priority="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v8, Ld3/b;->c:La3/c;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", name="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Ld3/a;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " for destination "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Ld3/b;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v9, LB/d;

    const/16 v6, 0x15

    const/4 v7, 0x0

    move-object v2, v9

    move-object v3, v1

    move-object v4, v8

    invoke-direct/range {v2 .. v7}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    invoke-virtual {v1, v9}, Lj3/h;->f(Lj3/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lh3/a;->a:Li3/d;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v8, v2, v1}, Li3/d;->a(Ld3/b;IZ)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public i(Lx/B;)V
    .locals 4

    invoke-interface {p1}, Lx/B;->j()Lx/A;

    move-result-object v0

    instance-of v1, v0, LD/b;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, LD/b;

    iget-object v0, v0, LD/b;->a:Lz/m;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-interface {v0}, Lz/m;->k()Lz/k;

    move-result-object v1

    sget-object v3, Lz/k;->N:Lz/k;

    if-eq v1, v3, :cond_1

    invoke-interface {v0}, Lz/m;->k()Lz/k;

    move-result-object v1

    sget-object v3, Lz/k;->L:Lz/k;

    if-eq v1, v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Lz/m;->l()Lz/j;

    move-result-object v1

    sget-object v3, Lz/j;->M:Lz/j;

    if-eq v1, v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v0}, Lz/m;->d()Lz/l;

    move-result-object v0

    sget-object v1, Lz/l;->L:Lz/l;

    if-eq v0, v1, :cond_3

    :goto_1
    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LD/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    goto :goto_3

    :cond_3
    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    const/4 v3, 0x3

    if-lt v1, v3, :cond_4

    invoke-virtual {p0}, LB/d;->g()Ljava/lang/Object;

    move-result-object v2

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_4
    :goto_2
    iget-object v1, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast p1, LD/c;

    if-eqz p1, :cond_5

    if-eqz v2, :cond_5

    check-cast v2, Lx/B;

    invoke-interface {v2}, Ljava/lang/AutoCloseable;->close()V

    :cond_5
    :goto_3
    return-void

    :goto_4
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public j()LO0/s;
    .locals 1

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->c:LO0/s;

    return-object v0
.end method

.method public k(I)Landroid/content/res/ColorStateList;
    .locals 3

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    if-eqz v1, :cond_0

    iget-object v2, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2, v1}, LO3/E4;->a(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method

.method public l()Ly1/b;
    .locals 7

    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v0

    iget-object v1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v1, Lj4/a;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v2, Ly1/b;

    if-eqz v2, :cond_0

    iget-object v3, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/os/LocaleList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v3, :cond_0

    monitor-exit v1

    return-object v2

    :cond_0
    :try_start_1
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    new-instance v5, Ly1/a;

    invoke-virtual {v0, v4}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v6

    invoke-direct {v5, v6}, Ly1/a;-><init>(Ljava/util/Locale;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    new-instance v2, Ly1/b;

    invoke-direct {v2, v3}, Ly1/b;-><init>(Ljava/util/List;)V

    iput-object v0, p0, LB/d;->J:Ljava/lang/Object;

    iput-object v2, p0, LB/d;->K:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    return-object v2

    :goto_1
    monitor-exit v1

    throw v0
.end method

.method public m()LD1/c;
    .locals 1

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->a:LD1/c;

    return-object v0
.end method

.method public n(Ljava/lang/Throwable;)V
    .locals 6

    iget v0, p0, LB/d;->I:I

    packed-switch v0, :pswitch_data_0

    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    iget-object v1, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v1, LI1/i;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Lx/T;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    const-string v5, " cancelled."

    invoke-static {v3, v4, v5}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    move-result p1

    invoke-static {v2, p1}, LO3/S3;->e(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v2}, LI1/i;->a(Ljava/lang/Object;)Z

    :goto_0
    return-void

    :pswitch_0
    iget-object p1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast p1, LL/e;

    const/4 v0, 0x0

    iput-object v0, p1, LL/e;->f:Ljava/lang/Object;

    iget-object p1, p0, LB/d;->J:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/i;

    iget-object v2, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v2, Lz/q;

    invoke-interface {v2, v1}, Lz/q;->k(Lz/i;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_0
    .end packed-switch
.end method

.method public o(I)Landroid/graphics/drawable/Drawable;
    .locals 2

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p0, LB/d;->J:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    invoke-static {p1, v1}, LO3/E4;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .locals 3

    iget v0, p0, LB/d;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Landroid/view/Surface;

    iget-object p1, p0, LB/d;->J:Ljava/lang/Object;

    check-cast p1, LW3/a;

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LI1/i;

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2, p1, v0, v1}, LC/h;->e(ZLW3/a;LI1/i;LB/a;)V

    return-void

    :pswitch_0
    check-cast p1, Ljava/lang/Void;

    iget-object p1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast p1, LL/e;

    const/4 v0, 0x0

    iput-object v0, p1, LL/e;->f:Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_0
    .end packed-switch
.end method

.method public p(IILk/u;)Landroid/graphics/Typeface;
    .locals 8

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, Landroid/content/res/TypedArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    const/4 p1, 0x0

    if-nez v3, :cond_0

    return-object p1

    :cond_0
    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, Landroid/util/TypedValue;

    if-nez v0, :cond_1

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, LB/d;->L:Ljava/lang/Object;

    :cond_1
    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Landroid/util/TypedValue;

    sget-object v0, LM1/l;->a:Ljava/lang/ThreadLocal;

    iget-object v0, p0, LB/d;->J:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->isRestricted()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v7, 0x1

    move v5, p2

    move-object v6, p3

    invoke-static/range {v2 .. v7}, LM1/l;->a(Landroid/content/Context;ILandroid/util/TypedValue;ILM1/b;Z)Landroid/graphics/Typeface;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public q()LR0/c;
    .locals 1

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LR0/c;

    return-object v0
.end method

.method public r()LD1/m;
    .locals 1

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->b:LD1/m;

    return-object v0
.end method

.method public s()J
    .locals 2

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iget-wide v0, v0, LQ0/a;->d:J

    return-wide v0
.end method

.method public t(La3/b;La3/d;)Ld3/g;
    .locals 3

    iget-object v0, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v0, Ld3/g;

    iget-object v1, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v1, Ld3/b;

    iget-object v2, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v2, Ld3/h;

    invoke-direct {v0, v1, p1, p2, v2}, Ld3/g;-><init>(Ld3/b;La3/b;La3/d;Ld3/h;)V

    return-object v0

    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string v1, "%s is not supported byt this factory. Supported encodings are: %s."

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, LB/d;->I:I

    sparse-switch v0, :sswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NavDeepLinkRequest{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v1, Landroid/net/Uri;

    if-eqz v1, :cond_0

    const-string v2, " uri="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v1, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v2, " action="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    iget-object v1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    const-string v2, " mimetype="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sb.toString()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :sswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v1, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v1, LB/d;

    iget-object v1, v1, LB/d;->L:Ljava/lang/Object;

    check-cast v1, LB/d;

    const-string v2, ""

    :goto_0
    if-eqz v1, :cond_5

    iget-object v3, v1, LB/d;->K:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->isArray()Z

    move-result v2

    if-eqz v2, :cond_4

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->deepToString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_1
    iget-object v1, v1, LB/d;->L:Ljava/lang/Object;

    check-cast v1, LB/d;

    const-string v2, ", "

    goto :goto_0

    :cond_5
    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_1
        0x1c -> :sswitch_0
    .end sparse-switch
.end method

.method public u(Ljava/lang/CharSequence;IILi2/v;)Z
    .locals 7

    const/4 v0, 0x1

    iget v1, p4, Li2/v;->c:I

    and-int/lit8 v1, v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v1, :cond_4

    iget-object v1, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v1, Li2/d;

    invoke-virtual {p4}, Li2/v;->c()Lj2/a;

    move-result-object v4

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lj2/c;->a(I)I

    move-result v5

    if-eqz v5, :cond_0

    iget-object v6, v4, Lj2/c;->L:Ljava/lang/Object;

    check-cast v6, Ljava/nio/ByteBuffer;

    iget v4, v4, Lj2/c;->I:I

    add-int/2addr v5, v4

    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->getShort(I)S

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Li2/d;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v4}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    invoke-virtual {v4}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    :goto_0
    if-ge p2, p3, :cond_2

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/2addr p2, v0

    goto :goto_0

    :cond_2
    iget-object p1, v1, Li2/d;->a:Landroid/text/TextPaint;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget p3, LN1/c;->a:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->hasGlyph(Ljava/lang/String;)Z

    move-result p1

    iget p2, p4, Li2/v;->c:I

    and-int/lit8 p2, p2, 0x4

    if-eqz p1, :cond_3

    or-int/lit8 p1, p2, 0x2

    goto :goto_1

    :cond_3
    or-int/lit8 p1, p2, 0x1

    :goto_1
    iput p1, p4, Li2/v;->c:I

    :cond_4
    iget p1, p4, Li2/v;->c:I

    and-int/lit8 p1, p1, 0x3

    if-ne p1, v2, :cond_5

    goto :goto_2

    :cond_5
    move v0, v3

    :goto_2
    return v0
.end method

.method public v()Z
    .locals 2

    iget-object v0, p0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    iget-object v0, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lg1/C0;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LC/f;

    iget-object v0, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lg1/C0;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LC/f;

    iget-object v0, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lg1/C0;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    xor-int/2addr v0, v1

    return v0
.end method

.method public x(Ljava/lang/CharSequence;IIIZLi2/n;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p6

    new-instance v5, Li2/p;

    iget-object v6, v0, LB/d;->K:Ljava/lang/Object;

    check-cast v6, LI0/a;

    iget-object v6, v6, LI0/a;->K:Ljava/lang/Object;

    check-cast v6, Li2/s;

    invoke-direct {v5, v6}, Li2/p;-><init>(Li2/s;)V

    invoke-static/range {p1 .. p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move v9, v6

    move v11, v7

    move v10, v8

    move/from16 v6, p2

    :cond_0
    :goto_0
    move v8, v6

    :goto_1
    const/4 v12, 0x2

    if-ge v6, v2, :cond_f

    if-ge v10, v3, :cond_f

    if-eqz v11, :cond_f

    iget-object v13, v5, Li2/p;->c:Li2/s;

    iget-object v13, v13, Li2/s;->a:Landroid/util/SparseArray;

    if-nez v13, :cond_1

    const/4 v13, 0x0

    goto :goto_2

    :cond_1
    invoke-virtual {v13, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Li2/s;

    :goto_2
    iget v14, v5, Li2/p;->a:I

    const/4 v15, 0x3

    if-eq v14, v12, :cond_3

    if-nez v13, :cond_2

    invoke-virtual {v5}, Li2/p;->a()V

    :goto_3
    move v13, v7

    goto :goto_6

    :cond_2
    iput v12, v5, Li2/p;->a:I

    iput-object v13, v5, Li2/p;->c:Li2/s;

    iput v7, v5, Li2/p;->f:I

    :goto_4
    move v13, v12

    goto :goto_6

    :cond_3
    if-eqz v13, :cond_4

    iput-object v13, v5, Li2/p;->c:Li2/s;

    iget v13, v5, Li2/p;->f:I

    add-int/2addr v13, v7

    iput v13, v5, Li2/p;->f:I

    goto :goto_4

    :cond_4
    const v13, 0xfe0e

    if-ne v9, v13, :cond_5

    invoke-virtual {v5}, Li2/p;->a()V

    goto :goto_3

    :cond_5
    const v13, 0xfe0f

    if-ne v9, v13, :cond_6

    goto :goto_4

    :cond_6
    iget-object v13, v5, Li2/p;->c:Li2/s;

    iget-object v14, v13, Li2/s;->b:Li2/v;

    if-eqz v14, :cond_9

    iget v14, v5, Li2/p;->f:I

    if-ne v14, v7, :cond_8

    invoke-virtual {v5}, Li2/p;->b()Z

    move-result v13

    if-eqz v13, :cond_7

    iget-object v13, v5, Li2/p;->c:Li2/s;

    iput-object v13, v5, Li2/p;->d:Li2/s;

    invoke-virtual {v5}, Li2/p;->a()V

    :goto_5
    move v13, v15

    goto :goto_6

    :cond_7
    invoke-virtual {v5}, Li2/p;->a()V

    goto :goto_3

    :cond_8
    iput-object v13, v5, Li2/p;->d:Li2/s;

    invoke-virtual {v5}, Li2/p;->a()V

    goto :goto_5

    :cond_9
    invoke-virtual {v5}, Li2/p;->a()V

    goto :goto_3

    :goto_6
    iput v9, v5, Li2/p;->e:I

    if-eq v13, v7, :cond_e

    if-eq v13, v12, :cond_c

    if-eq v13, v15, :cond_a

    goto :goto_1

    :cond_a
    if-nez p5, :cond_b

    iget-object v12, v5, Li2/p;->d:Li2/s;

    iget-object v12, v12, Li2/s;->b:Li2/v;

    invoke-virtual {v0, v1, v8, v6, v12}, LB/d;->u(Ljava/lang/CharSequence;IILi2/v;)Z

    move-result v12

    if-nez v12, :cond_0

    :cond_b
    iget-object v11, v5, Li2/p;->d:Li2/s;

    iget-object v11, v11, Li2/s;->b:Li2/v;

    invoke-interface {v4, v1, v8, v6, v11}, Li2/n;->c(Ljava/lang/CharSequence;IILi2/v;)Z

    move-result v11

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    :cond_c
    invoke-static {v9}, Ljava/lang/Character;->charCount(I)I

    move-result v12

    add-int/2addr v12, v6

    if-ge v12, v2, :cond_d

    invoke-static {v1, v12}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v6

    move v9, v6

    :cond_d
    move v6, v12

    goto/16 :goto_1

    :cond_e
    invoke-static {v1, v8}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v6, v8

    if-ge v6, v2, :cond_0

    invoke-static {v1, v6}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v8

    move v9, v8

    goto/16 :goto_0

    :cond_f
    iget v2, v5, Li2/p;->a:I

    if-ne v2, v12, :cond_12

    iget-object v2, v5, Li2/p;->c:Li2/s;

    iget-object v2, v2, Li2/s;->b:Li2/v;

    if-eqz v2, :cond_12

    iget v2, v5, Li2/p;->f:I

    if-gt v2, v7, :cond_10

    invoke-virtual {v5}, Li2/p;->b()Z

    move-result v2

    if-eqz v2, :cond_12

    :cond_10
    if-ge v10, v3, :cond_12

    if-eqz v11, :cond_12

    if-nez p5, :cond_11

    iget-object v2, v5, Li2/p;->c:Li2/s;

    iget-object v2, v2, Li2/s;->b:Li2/v;

    invoke-virtual {v0, v1, v8, v6, v2}, LB/d;->u(Ljava/lang/CharSequence;IILi2/v;)Z

    move-result v2

    if-nez v2, :cond_12

    :cond_11
    iget-object v2, v5, Li2/p;->c:Li2/s;

    iget-object v2, v2, Li2/s;->b:Li2/v;

    invoke-interface {v4, v1, v8, v6, v2}, Li2/n;->c(Ljava/lang/CharSequence;IILi2/v;)Z

    :cond_12
    invoke-interface/range {p6 .. p6}, Li2/n;->b()Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public z()V
    .locals 1

    iget-object v0, p0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, Landroid/content/res/TypedArray;

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method
