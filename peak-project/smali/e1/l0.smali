.class public final Le1/l0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final synthetic a:Le1/l0;

.field public static final b:Le1/n0;

.field public static final c:Le1/n0;

.field public static final d:Le1/n0;

.field public static final e:Le1/n0;

.field public static final f:Le1/n0;

.field public static final g:Le1/n0;

.field public static final h:Le1/n0;

.field public static final i:Le1/n0;

.field public static final j:Le1/n0;


# direct methods
.method static constructor <clinit>()V
    .locals 18

    const/4 v2, 0x6

    const/4 v3, 0x4

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x1

    new-instance v8, Le1/l0;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    sput-object v8, Le1/l0;->a:Le1/l0;

    new-instance v8, Le1/n0;

    const-string v9, "caption bar"

    invoke-direct {v8, v9}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v8, Le1/l0;->b:Le1/n0;

    new-instance v9, Le1/n0;

    const-string v10, "display cutout"

    invoke-direct {v9, v10}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v9, Le1/l0;->c:Le1/n0;

    new-instance v10, Le1/n0;

    const-string v11, "ime"

    invoke-direct {v10, v11}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v10, Le1/l0;->d:Le1/n0;

    new-instance v11, Le1/n0;

    const-string v12, "mandatory system gestures"

    invoke-direct {v11, v12}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v11, Le1/l0;->e:Le1/n0;

    new-instance v12, Le1/n0;

    const-string v13, "navigation bars"

    invoke-direct {v12, v13}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v12, Le1/l0;->f:Le1/n0;

    new-instance v13, Le1/n0;

    const-string v14, "status bars"

    invoke-direct {v13, v14}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v13, Le1/l0;->g:Le1/n0;

    new-array v14, v6, [Le1/m0;

    aput-object v13, v14, v5

    aput-object v12, v14, v7

    aput-object v8, v14, v4

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15, v6}, Ljava/util/ArrayList;-><init>(I)V

    move v0, v5

    :goto_0
    if-ge v0, v6, :cond_0

    aget-object v16, v14, v0

    move-object/from16 v1, v16

    check-cast v1, Le1/n0;

    iget-object v1, v1, Le1/n0;->c:Le1/o;

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v0, v7

    goto :goto_0

    :cond_0
    new-array v0, v5, [Le1/o;

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le1/o;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le1/o;

    new-instance v1, Le1/o;

    invoke-direct {v1, v0}, Le1/o;-><init>([Le1/o;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v6}, Ljava/util/ArrayList;-><init>(I)V

    move v1, v5

    :goto_1
    if-ge v1, v6, :cond_1

    aget-object v15, v14, v1

    check-cast v15, Le1/n0;

    iget-object v15, v15, Le1/n0;->d:Le1/o;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v1, v7

    goto :goto_1

    :cond_1
    new-array v1, v5, [Le1/o;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le1/o;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le1/o;

    new-instance v1, Le1/o;

    invoke-direct {v1, v0}, Le1/o;-><init>([Le1/o;)V

    new-instance v0, Le1/n0;

    const-string v1, "system gestures"

    invoke-direct {v0, v1}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v0, Le1/l0;->h:Le1/n0;

    new-instance v1, Le1/n0;

    const-string v14, "tappable element"

    invoke-direct {v1, v14}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v1, Le1/l0;->i:Le1/n0;

    new-instance v14, Le1/n0;

    const-string v15, "waterfall"

    invoke-direct {v14, v15}, Le1/n0;-><init>(Ljava/lang/String;)V

    sput-object v14, Le1/l0;->j:Le1/n0;

    new-array v15, v2, [Le1/m0;

    aput-object v13, v15, v5

    aput-object v12, v15, v7

    aput-object v8, v15, v4

    aput-object v9, v15, v6

    aput-object v10, v15, v3

    const/16 v16, 0x5

    aput-object v1, v15, v16

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v2}, Ljava/util/ArrayList;-><init>(I)V

    move v4, v5

    :goto_2
    if-ge v4, v2, :cond_2

    aget-object v17, v15, v4

    move-object/from16 v3, v17

    check-cast v3, Le1/n0;

    iget-object v3, v3, Le1/n0;->c:Le1/o;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v4, v7

    const/4 v3, 0x4

    goto :goto_2

    :cond_2
    new-array v3, v5, [Le1/o;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Le1/o;

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Le1/o;

    new-instance v4, Le1/o;

    invoke-direct {v4, v3}, Le1/o;-><init>([Le1/o;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    move v4, v5

    :goto_3
    if-ge v4, v2, :cond_3

    aget-object v6, v15, v4

    check-cast v6, Le1/n0;

    iget-object v6, v6, Le1/n0;->d:Le1/o;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v4, v7

    goto :goto_3

    :cond_3
    new-array v4, v5, [Le1/o;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Le1/o;

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Le1/o;

    new-instance v4, Le1/o;

    invoke-direct {v4, v3}, Le1/o;-><init>([Le1/o;)V

    const/4 v3, 0x4

    new-array v4, v3, [Le1/m0;

    aput-object v11, v4, v5

    aput-object v0, v4, v7

    const/4 v6, 0x2

    aput-object v1, v4, v6

    const/4 v6, 0x3

    aput-object v14, v4, v6

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v15, v5

    :goto_4
    if-ge v15, v3, :cond_4

    aget-object v3, v4, v15

    check-cast v3, Le1/n0;

    iget-object v3, v3, Le1/n0;->c:Le1/o;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v15, v7

    const/4 v3, 0x4

    goto :goto_4

    :cond_4
    new-array v3, v5, [Le1/o;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Le1/o;

    array-length v6, v3

    invoke-static {v3, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Le1/o;

    new-instance v6, Le1/o;

    invoke-direct {v6, v3}, Le1/o;-><init>([Le1/o;)V

    new-instance v3, Ljava/util/ArrayList;

    const/4 v6, 0x4

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(I)V

    move v15, v5

    :goto_5
    if-ge v15, v6, :cond_5

    aget-object v6, v4, v15

    check-cast v6, Le1/n0;

    iget-object v6, v6, Le1/n0;->d:Le1/o;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v15, v7

    const/4 v6, 0x4

    goto :goto_5

    :cond_5
    new-array v4, v5, [Le1/o;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Le1/o;

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Le1/o;

    new-instance v4, Le1/o;

    invoke-direct {v4, v3}, Le1/o;-><init>([Le1/o;)V

    const/16 v3, 0x9

    new-array v4, v3, [Le1/m0;

    aput-object v13, v4, v5

    aput-object v12, v4, v7

    const/4 v3, 0x2

    aput-object v8, v4, v3

    const/4 v3, 0x3

    aput-object v10, v4, v3

    const/4 v3, 0x4

    aput-object v0, v4, v3

    const/4 v0, 0x5

    aput-object v11, v4, v0

    aput-object v1, v4, v2

    const/4 v0, 0x7

    aput-object v9, v4, v0

    const/16 v0, 0x8

    aput-object v14, v4, v0

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    move v2, v5

    :goto_6
    if-ge v2, v1, :cond_6

    aget-object v1, v4, v2

    check-cast v1, Le1/n0;

    iget-object v1, v1, Le1/n0;->c:Le1/o;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v2, v7

    const/16 v1, 0x9

    goto :goto_6

    :cond_6
    new-array v1, v5, [Le1/o;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le1/o;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le1/o;

    new-instance v1, Le1/o;

    invoke-direct {v1, v0}, Le1/o;-><init>([Le1/o;)V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    move v2, v5

    :goto_7
    if-ge v2, v1, :cond_7

    aget-object v3, v4, v2

    check-cast v3, Le1/n0;

    iget-object v3, v3, Le1/n0;->d:Le1/o;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v2, v7

    goto :goto_7

    :cond_7
    new-array v1, v5, [Le1/o;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le1/o;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le1/o;

    new-instance v1, Le1/o;

    invoke-direct {v1, v0}, Le1/o;-><init>([Le1/o;)V

    return-void
.end method
