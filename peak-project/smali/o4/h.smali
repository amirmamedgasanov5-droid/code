.class public final synthetic Lo4/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LP3/U7;


# instance fields
.field public I:J

.field public final J:Ljava/lang/Object;

.field public final K:Ljava/lang/Object;

.field public final L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lo4/a;JLP3/C5;Lk4/a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo4/h;->J:Ljava/lang/Object;

    iput-wide p2, p0, Lo4/h;->I:J

    iput-object p4, p0, Lo4/h;->K:Ljava/lang/Object;

    iput-object p5, p0, Lo4/h;->L:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lo4/h;)V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iget-object v0, p1, Lo4/h;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lo4/h;->J:Ljava/lang/Object;

    .line 4
    iget-object v0, p1, Lo4/h;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lo4/h;->K:Ljava/lang/Object;

    .line 5
    iget-object v0, p1, Lo4/h;->L:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lo4/h;->L:Ljava/lang/Object;

    .line 6
    iget-wide v0, p1, Lo4/h;->I:J

    iput-wide v0, p0, Lo4/h;->I:J

    return-void
.end method

.method public constructor <init>(Lx/F;)V
    .locals 5

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo4/h;->J:Ljava/lang/Object;

    .line 9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lo4/h;->K:Ljava/lang/Object;

    .line 10
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lo4/h;->L:Ljava/lang/Object;

    const-wide/16 v3, 0x1388

    .line 11
    iput-wide v3, p0, Lo4/h;->I:J

    .line 12
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 13
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 14
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public a()LF0/A;
    .locals 12

    iget-object v0, p0, Lo4/h;->J:Ljava/lang/Object;

    check-cast v0, Lo4/a;

    iget-wide v1, p0, Lo4/h;->I:J

    iget-object v3, p0, Lo4/h;->K:Ljava/lang/Object;

    check-cast v3, LP3/C5;

    iget-object v4, p0, Lo4/h;->L:Ljava/lang/Object;

    check-cast v4, Lk4/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, LP3/A0;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    new-instance v6, LK/d;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    const-wide v7, 0x7fffffffffffffffL

    and-long/2addr v1, v7

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v6, LK/d;->I:Ljava/lang/Object;

    iput-object v3, v6, LK/d;->J:Ljava/lang/Object;

    sget-boolean v1, Lo4/a;->i:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v6, LK/d;->K:Ljava/lang/Object;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v1, v6, LK/d;->L:Ljava/lang/Object;

    iput-object v1, v6, LK/d;->M:Ljava/lang/Object;

    new-instance v1, LP3/t5;

    invoke-direct {v1, v6}, LP3/t5;-><init>(LK/d;)V

    iput-object v1, v5, LP3/A0;->a:Ljava/lang/Object;

    iget v1, v4, Lk4/a;->d:I

    const/4 v2, 0x0

    const/16 v3, 0x23

    const v6, 0x32315659

    const/16 v7, 0x11

    const/4 v8, -0x1

    if-ne v1, v8, :cond_0

    iget-object v4, v4, Lk4/a;->a:Landroid/graphics/Bitmap;

    invoke-static {v4}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result v4

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    if-eq v1, v7, :cond_8

    if-eq v1, v6, :cond_8

    if-eq v1, v3, :cond_7

    move v4, v2

    :goto_0
    new-instance v9, Lo0/p;

    const/16 v10, 0x9

    const/4 v11, 0x0

    invoke-direct {v9, v10, v11}, Lo0/p;-><init>(IZ)V

    if-eq v1, v8, :cond_5

    if-eq v1, v3, :cond_4

    if-eq v1, v6, :cond_3

    const/16 v3, 0x10

    if-eq v1, v3, :cond_2

    if-eq v1, v7, :cond_1

    sget-object v1, LP3/o5;->J:LP3/o5;

    goto :goto_1

    :cond_1
    sget-object v1, LP3/o5;->L:LP3/o5;

    goto :goto_1

    :cond_2
    sget-object v1, LP3/o5;->K:LP3/o5;

    goto :goto_1

    :cond_3
    sget-object v1, LP3/o5;->M:LP3/o5;

    goto :goto_1

    :cond_4
    sget-object v1, LP3/o5;->N:LP3/o5;

    goto :goto_1

    :cond_5
    sget-object v1, LP3/o5;->O:LP3/o5;

    :goto_1
    iput-object v1, v9, Lo0/p;->J:Ljava/lang/Object;

    const v1, 0x7fffffff

    and-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v9, Lo0/p;->K:Ljava/lang/Object;

    new-instance v1, LP3/p5;

    invoke-direct {v1, v9}, LP3/p5;-><init>(Lo0/p;)V

    iput-object v1, v5, LP3/A0;->b:Ljava/lang/Object;

    new-instance v1, Lh4/c;

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4}, Lh4/c;-><init>(IZ)V

    iget-object v3, v0, Lo4/a;->g:Lp4/a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, LP3/e7;->J:LP3/e7;

    iput-object v3, v1, Lh4/c;->J:Ljava/lang/Object;

    new-instance v3, LP3/f7;

    invoke-direct {v3, v1}, LP3/f7;-><init>(Lh4/c;)V

    iput-object v3, v5, LP3/A0;->c:Ljava/lang/Object;

    new-instance v1, LP3/d7;

    invoke-direct {v1, v5}, LP3/d7;-><init>(LP3/A0;)V

    new-instance v3, LP3/j5;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iget-object v0, v0, Lo4/a;->g:Lp4/a;

    invoke-virtual {v0}, Lp4/a;->a()Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, LP3/B5;->K:LP3/B5;

    goto :goto_2

    :cond_6
    sget-object v0, LP3/B5;->J:LP3/B5;

    :goto_2
    iput-object v0, v3, LP3/j5;->K:Ljava/lang/Object;

    iput-object v1, v3, LP3/j5;->L:Ljava/lang/Object;

    new-instance v0, LF0/A;

    invoke-direct {v0, v3, v2}, LF0/A;-><init>(LP3/j5;I)V

    return-object v0

    :cond_7
    invoke-static {v4}, Lu3/s;->f(Ljava/lang/Object;)V

    throw v4

    :cond_8
    invoke-static {v4}, Lu3/s;->f(Ljava/lang/Object;)V

    throw v4
.end method
