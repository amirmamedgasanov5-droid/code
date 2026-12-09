.class public Lh4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;
.implements Lt3/j;
.implements LR/s;
.implements Ly4/v;
.implements LT3/d;
.implements Lf0/K;
.implements Lk3/b;
.implements Lf3/b;
.implements Lk/l;
.implements Le/b;
.implements LC/c;


# instance fields
.field public final synthetic I:I

.field public J:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Lh4/c;->I:I

    sparse-switch p1, :sswitch_data_0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, LT3/j;

    invoke-direct {p1}, LT3/j;-><init>()V

    iput-object p1, p0, Lh4/c;->J:Ljava/lang/Object;

    return-void

    .line 3
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lh4/c;->J:Ljava/lang/Object;

    return-void

    .line 5
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance p1, Lx0/b;

    const/16 v0, 0x10

    new-array v0, v0, [Lb0/k;

    invoke-direct {p1, v0}, Lx0/b;-><init>([Ljava/lang/Object;)V

    .line 7
    iput-object p1, p0, Lh4/c;->J:Ljava/lang/Object;

    return-void

    .line 8
    :sswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance p1, LO/s;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, LO/s;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lh4/c;->J:Ljava/lang/Object;

    return-void

    .line 10
    :sswitch_3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance p1, LW1/f;

    .line 12
    invoke-direct {p1, p0}, LW1/f;-><init>(Lh4/c;)V

    .line 13
    iput-object p1, p0, Lh4/c;->J:Ljava/lang/Object;

    return-void

    :sswitch_data_0
    .sparse-switch
        0xe -> :sswitch_3
        0x11 -> :sswitch_2
        0x12 -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 14
    iput p1, p0, Lh4/c;->I:I

    iput-object p2, p0, Lh4/c;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(IZ)V
    .locals 0

    .line 15
    iput p1, p0, Lh4/c;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;)V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lh4/c;->I:I

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    .line 17
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh4/b;

    iget-object v1, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    .line 18
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    iget-object v0, v0, Lh4/b;->a:Ld4/a;

    const-class v2, Lh4/a;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>(Lk/m;)V
    .locals 1

    const/16 v0, 0x18

    iput v0, p0, Lh4/c;->I:I

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Lk/t;

    invoke-direct {v0, p1}, Lk/t;-><init>(Lk/m;)V

    iput-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([J)V
    .locals 5

    const/4 v0, 0x3

    iput v0, p0, Lh4/c;->I:I

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_4

    .line 23
    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object p1

    .line 24
    new-instance v0, LO/A;

    array-length v1, p1

    invoke-direct {v0, v1}, LO/A;-><init>(I)V

    .line 25
    iget v1, v0, LO/A;->b:I

    if-ltz v1, :cond_3

    .line 26
    array-length v2, p1

    if-nez v2, :cond_0

    goto :goto_0

    .line 27
    :cond_0
    array-length v2, p1

    add-int/2addr v2, v1

    .line 28
    iget-object v3, v0, LO/A;->a:[J

    .line 29
    array-length v4, v3

    if-ge v4, v2, :cond_1

    .line 30
    array-length v4, v3

    mul-int/lit8 v4, v4, 0x3

    div-int/lit8 v4, v4, 0x2

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 31
    invoke-static {v3, v2}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    const-string v3, "copyOf(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, LO/A;->a:[J

    .line 32
    :cond_1
    iget-object v2, v0, LO/A;->a:[J

    .line 33
    iget v3, v0, LO/A;->b:I

    if-eq v1, v3, :cond_2

    .line 34
    array-length v4, p1

    add-int/2addr v4, v1

    .line 35
    invoke-static {v2, v2, v4, v1, v3}, Ly4/k;->h([J[JIII)V

    .line 36
    :cond_2
    array-length v3, p1

    const/4 v4, 0x0

    invoke-static {p1, v2, v1, v4, v3}, Ly4/k;->h([J[JIII)V

    .line 37
    iget v1, v0, LO/A;->b:I

    array-length p1, p1

    add-int/2addr v1, p1

    iput v1, v0, LO/A;->b:I

    goto :goto_0

    .line 38
    :cond_3
    const-string p1, ""

    invoke-static {p1}, LP/a;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    .line 39
    :cond_4
    new-instance v0, LO/A;

    const/16 p1, 0x10

    .line 40
    invoke-direct {v0, p1}, LO/A;-><init>(I)V

    .line 41
    :goto_0
    iput-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Landroid/view/KeyEvent;)Lf0/J;
    .locals 6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, LO3/j4;->a(I)J

    move-result-wide v2

    sget-wide v4, Lf0/a0;->i:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lf0/J;->s0:Lf0/J;

    goto/16 :goto_0

    :cond_0
    sget-wide v4, Lf0/a0;->j:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v1, Lf0/J;->t0:Lf0/J;

    goto/16 :goto_0

    :cond_1
    sget-wide v4, Lf0/a0;->k:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v1, Lf0/J;->v0:Lf0/J;

    goto/16 :goto_0

    :cond_2
    sget-wide v4, Lf0/a0;->l:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v1, Lf0/J;->u0:Lf0/J;

    goto/16 :goto_0

    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, LO3/j4;->a(I)J

    move-result-wide v2

    sget-wide v4, Lf0/a0;->i:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v1, Lf0/J;->M:Lf0/J;

    goto/16 :goto_0

    :cond_4
    sget-wide v4, Lf0/a0;->j:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v1, Lf0/J;->L:Lf0/J;

    goto/16 :goto_0

    :cond_5
    sget-wide v4, Lf0/a0;->k:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v1, Lf0/J;->O:Lf0/J;

    goto/16 :goto_0

    :cond_6
    sget-wide v4, Lf0/a0;->l:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v1, Lf0/J;->N:Lf0/J;

    goto/16 :goto_0

    :cond_7
    sget-wide v4, Lf0/a0;->c:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v1, Lf0/J;->d0:Lf0/J;

    goto/16 :goto_0

    :cond_8
    sget-wide v4, Lf0/a0;->v:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v1, Lf0/J;->g0:Lf0/J;

    goto :goto_0

    :cond_9
    sget-wide v4, Lf0/a0;->u:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v1, Lf0/J;->f0:Lf0/J;

    goto :goto_0

    :cond_a
    sget-wide v4, Lf0/a0;->h:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v1, Lf0/J;->A0:Lf0/J;

    goto :goto_0

    :cond_b
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, LO3/j4;->a(I)J

    move-result-wide v2

    sget-wide v4, Lf0/a0;->p:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v1, Lf0/J;->w0:Lf0/J;

    goto :goto_0

    :cond_c
    sget-wide v4, Lf0/a0;->q:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v1, Lf0/J;->x0:Lf0/J;

    goto :goto_0

    :cond_d
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, LO3/j4;->a(I)J

    move-result-wide v2

    sget-wide v4, Lf0/a0;->u:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v1, Lf0/J;->h0:Lf0/J;

    goto :goto_0

    :cond_e
    sget-wide v4, Lf0/a0;->v:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v1, Lf0/J;->i0:Lf0/J;

    :cond_f
    :goto_0
    if-nez v1, :cond_10

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Lf0/L;

    invoke-virtual {v0, p1}, Lf0/L;->a(Landroid/view/KeyEvent;)Lf0/J;

    move-result-object v1

    :cond_10
    return-object v1
.end method

.method public b(LI1/i;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lh4/c;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, LC/l;

    iget-object v1, v0, LC/l;->N:LI1/i;

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "The result can only set once!"

    invoke-static {v2, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object p1, v0, LC/l;->N:LI1/i;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ListFuture["

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_0
    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, LC/d;

    iget-object v1, v0, LC/d;->J:LI1/i;

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    const-string v2, "The result can only set once!"

    invoke-static {v2, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object p1, v0, LC/d;->J:LI1/i;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "FutureChain["

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public c(ILW1/e;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, LY2/g;

    iget-object p1, p1, LY2/g;->b:Ljava/lang/String;

    invoke-static {p1}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public e(I)LW1/e;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public f(B)V
    .locals 1

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Landroid/os/Parcel;

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method

.method public g(Ljava/lang/Object;)V
    .locals 4

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [I

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_1

    :cond_0
    const/4 v3, -0x1

    :goto_1
    aput v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, Ln2/z;

    iget-object v0, p1, Ln2/z;->C:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln2/w;

    const-string v1, "FragmentManager"

    if-nez v0, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No permissions were requested for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_2
    iget-object v0, v0, Ln2/w;->I:Ljava/lang/String;

    iget-object p1, p1, Ln2/z;->c:LI0/a;

    invoke-virtual {p1, v0}, LI0/a;->j(Ljava/lang/String;)Ln2/n;

    move-result-object p1

    if-nez p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Permission request result delivered for unknown Fragment "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_2
    return-void
.end method

.method public get(I)LR/A;
    .locals 0

    .line 7
    iget-object p1, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, LR/A;

    return-object p1
.end method

.method public get()Ljava/lang/Object;
    .locals 5

    .line 1
    new-instance v0, LN3/v;

    const/16 v1, 0xf

    .line 2
    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    .line 3
    new-instance v1, Lj4/a;

    const/16 v2, 0xe

    .line 4
    invoke-direct {v1, v2}, Lj4/a;-><init>(I)V

    .line 5
    sget-object v2, Lj3/a;->f:Lj3/a;

    iget-object v3, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v3, Le3/e;

    invoke-virtual {v3}, Le3/e;->get()Ljava/lang/Object;

    move-result-object v3

    .line 6
    new-instance v4, Lj3/h;

    check-cast v3, Lj3/k;

    invoke-direct {v4, v0, v1, v2, v3}, Lj3/h;-><init>(Ll3/a;Ll3/a;Lj3/a;Lj3/k;)V

    return-object v4
.end method

.method public h()Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Li3/h;

    iget-object v1, v0, Li3/h;->b:Lj3/c;

    check-cast v1, Lj3/h;

    invoke-virtual {v1}, Lj3/h;->c()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const/4 v2, 0x0

    :try_start_0
    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "SELECT distinct t._id, t.backend_name, t.priority, t.extras FROM transport_contexts AS t, events AS e WHERE e.context_id = t._id"

    invoke-virtual {v1, v4, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    sget-object v4, Lj3/e;->K:Lj3/e;

    invoke-static {v3, v4}, Lj3/h;->i(Landroid/database/Cursor;Lj3/f;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld3/b;

    iget-object v4, v0, Li3/h;->c:Li3/d;

    const/4 v5, 0x1

    invoke-virtual {v4, v3, v5, v2}, Li3/d;->a(Ld3/b;IZ)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v0
.end method

.method public i()Ljava/util/Iterator;
    .locals 1

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public j(F)V
    .locals 1

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Landroid/os/Parcel;

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method

.method public k(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    check-cast p1, LJ3/f;

    check-cast p2, LT3/e;

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, LJ3/d;

    new-instance v1, LJ3/e;

    invoke-direct {v1, p2}, LJ3/e;-><init>(LT3/e;)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, LJ3/o;

    invoke-virtual {p1}, LJ3/a;->e()Landroid/os/Parcel;

    move-result-object p2

    sget v2, LJ3/j;->a:I

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v0, v0, LJ3/d;->k:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, LJ3/a;->f(Landroid/os/Parcel;I)V

    return-void
.end method

.method public l(J)V
    .locals 8

    invoke-static {p1, p2}, LD1/o;->b(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, LD1/p;->a(JJ)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    const-wide v6, 0x100000000L

    invoke-static {v0, v1, v6, v7}, LD1/p;->a(JJ)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    const-wide v6, 0x200000000L

    invoke-static {v0, v1, v6, v7}, LD1/p;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v5, 0x2

    :cond_2
    :goto_0
    invoke-virtual {p0, v5}, Lh4/c;->f(B)V

    invoke-static {p1, p2}, LD1/o;->b(J)J

    move-result-wide v0

    invoke-static {v0, v1, v2, v3}, LD1/p;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p1, p2}, LD1/o;->c(J)F

    move-result p1

    invoke-virtual {p0, p1}, Lh4/c;->j(F)V

    :cond_3
    return-void
.end method

.method public m(I)LW1/e;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public n(Ljava/lang/Throwable;)V
    .locals 3

    iget-object p1, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, Lq/q0;

    invoke-virtual {p1}, Lq/q0;->m()V

    iget-object v0, p1, Lq/q0;->b:LP3/j5;

    invoke-virtual {v0}, LP3/j5;->g()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq/q0;

    if-ne v2, p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Lq/q0;->m()V

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v1, v0, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, v0, LP3/j5;->M:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public o()V
    .locals 3

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lh4/c;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Void;

    return-void

    :pswitch_0
    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, LV2/w0;

    invoke-virtual {v0, p1}, LV2/w0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_0
    .end packed-switch
.end method

.method public p(Landroid/view/View;IZ)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/autofill/AutofillManager;

    invoke-static {v0, p1, p2, p3}, LE3/a;->c(Landroid/view/autofill/AutofillManager;Landroid/view/View;IZ)V

    :cond_0
    return-void
.end method

.method public q(IILandroid/os/Bundle;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public r(Lo0/p;Lh1/v;)LT3/h;
    .locals 35

    move-object/from16 v0, p1

    new-instance v1, LO/s;

    iget-object v2, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-direct {v1, v3}, LO/s;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_4

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La1/t;

    iget-wide v7, v6, La1/t;->a:J

    move-object/from16 v9, p0

    iget-object v10, v9, Lh4/c;->J:Ljava/lang/Object;

    check-cast v10, LO/s;

    iget-object v11, v10, LO/s;->J:[J

    iget v12, v10, LO/s;->L:I

    invoke-static {v11, v12, v7, v8}, LP/a;->b([JIJ)I

    move-result v7

    if-ltz v7, :cond_0

    iget-object v8, v10, LO/s;->K:[Ljava/lang/Object;

    aget-object v7, v8, v7

    sget-object v8, LO/t;->a:Ljava/lang/Object;

    if-ne v7, v8, :cond_1

    :cond_0
    const/4 v7, 0x0

    :cond_1
    check-cast v7, La1/s;

    if-nez v7, :cond_2

    iget-wide v7, v6, La1/t;->b:J

    iget-wide v11, v6, La1/t;->d:J

    move-wide/from16 v24, v7

    move-wide/from16 v26, v11

    const/16 v28, 0x0

    move-object/from16 v8, p2

    goto :goto_1

    :cond_2
    iget-wide v11, v7, La1/s;->b:J

    move-object/from16 v8, p2

    invoke-virtual {v8, v11, v12}, Lh1/v;->E(J)J

    move-result-wide v11

    iget-wide v13, v7, La1/s;->a:J

    iget-boolean v7, v7, La1/s;->c:Z

    move/from16 v28, v7

    move-wide/from16 v26, v11

    move-wide/from16 v24, v13

    :goto_1
    new-instance v7, La1/r;

    iget-object v11, v6, La1/t;->i:Ljava/util/ArrayList;

    move-object/from16 v30, v11

    iget-wide v11, v6, La1/t;->j:J

    move-wide/from16 v31, v11

    iget-wide v11, v6, La1/t;->k:J

    move-wide/from16 v33, v11

    iget-wide v11, v6, La1/t;->a:J

    move-wide/from16 v16, v11

    iget-wide v13, v6, La1/t;->b:J

    move-wide/from16 v18, v13

    iget-wide v13, v6, La1/t;->d:J

    move-wide/from16 v20, v13

    iget-boolean v13, v6, La1/t;->e:Z

    move/from16 v22, v13

    iget v13, v6, La1/t;->f:F

    move/from16 v23, v13

    iget v13, v6, La1/t;->g:I

    move/from16 v29, v13

    move-object v15, v7

    invoke-direct/range {v15 .. v34}, La1/r;-><init>(JJJZFJJZILjava/util/ArrayList;JJ)V

    invoke-virtual {v1, v11, v12, v7}, LO/s;->b(JLjava/lang/Object;)V

    iget-wide v11, v6, La1/t;->a:J

    iget-boolean v7, v6, La1/t;->e:Z

    if-eqz v7, :cond_3

    new-instance v14, La1/s;

    move/from16 v20, v5

    iget-wide v4, v6, La1/t;->b:J

    move-object/from16 v21, v2

    move/from16 v22, v3

    iget-wide v2, v6, La1/t;->c:J

    move-object v13, v14

    move-object v6, v14

    move-wide v14, v4

    move-wide/from16 v16, v2

    move/from16 v18, v7

    invoke-direct/range {v13 .. v18}, La1/s;-><init>(JJZ)V

    invoke-virtual {v10, v11, v12, v6}, LO/s;->b(JLjava/lang/Object;)V

    goto :goto_2

    :cond_3
    move-object/from16 v21, v2

    move/from16 v22, v3

    move/from16 v20, v5

    invoke-virtual {v10, v11, v12}, LO/s;->c(J)V

    :goto_2
    add-int/lit8 v5, v20, 0x1

    move-object/from16 v2, v21

    move/from16 v3, v22

    goto/16 :goto_0

    :cond_4
    move-object/from16 v9, p0

    new-instance v2, LT3/h;

    invoke-direct {v2, v1, v0}, LT3/h;-><init>(LO/s;Lo0/p;)V

    return-object v2
.end method

.method public s()V
    .locals 3

    iget-object v0, p0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->onCheckIsTextEditor()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-object v1, v0

    :goto_1
    if-nez v1, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, LG1/a;

    const/16 v2, 0xc

    invoke-direct {v0, v2, v1}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void
.end method
