.class public final synthetic Lk0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lk0/g;

.field public final synthetic K:Lm0/e;


# direct methods
.method public synthetic constructor <init>(Lk0/g;Lm0/e;I)V
    .locals 0

    iput p3, p0, Lk0/b;->I:I

    iput-object p1, p0, Lk0/b;->J:Lk0/g;

    iput-object p2, p0, Lk0/b;->K:Lm0/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 6

    iget v0, p0, Lk0/b;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lk0/b;->J:Lk0/g;

    iget-object v0, v0, Lk0/g;->c:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    iget-object v1, p0, Lk0/b;->K:Lm0/e;

    invoke-interface {v1, v0}, Lm0/e;->T0(Le1/v;)LN0/c;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-interface {v0, v2, v3}, Le1/v;->j0(J)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, LN0/c;->i(J)LN0/c;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lk0/b;->J:Lk0/g;

    iget-object v1, v0, Lk0/g;->g:Lk0/a;

    new-instance v2, Lk0/b;

    iget-object v3, p0, Lk0/b;->K:Lm0/e;

    const/4 v4, 0x2

    invoke-direct {v2, v0, v3, v4}, Lk0/b;-><init>(Lk0/g;Lm0/e;I)V

    new-instance v3, Lkotlin/jvm/internal/u;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v4, LG0/c;

    const/16 v5, 0x17

    invoke-direct {v4, v3, v5, v2}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, v0, Lk0/g;->e:LF0/z;

    const-string v2, "positioner"

    invoke-virtual {v0, v2, v1, v4}, LF0/z;->d(Ljava/lang/Object;LK4/c;LK4/a;)V

    iget-object v0, v3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    if-eqz v0, :cond_0

    check-cast v0, LN0/c;

    return-object v0

    :cond_0
    const-string v0, "result"

    invoke-static {v0}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :pswitch_1
    iget-object v0, p0, Lk0/b;->J:Lk0/g;

    iget-object v1, v0, Lk0/g;->f:Lk0/a;

    new-instance v2, LA2/e;

    iget-object v3, p0, Lk0/b;->K:Lm0/e;

    const/16 v4, 0x16

    invoke-direct {v2, v4, v3}, LA2/e;-><init>(ILjava/lang/Object;)V

    new-instance v3, Lkotlin/jvm/internal/u;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v4, LG0/c;

    const/16 v5, 0x17

    invoke-direct {v4, v3, v5, v2}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, v0, Lk0/g;->e:LF0/z;

    const-string v2, "dataBuilder"

    invoke-virtual {v0, v2, v1, v4}, LF0/z;->d(Ljava/lang/Object;LK4/c;LK4/a;)V

    iget-object v0, v3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    if-eqz v0, :cond_1

    check-cast v0, Li0/c;

    return-object v0

    :cond_1
    const-string v0, "result"

    invoke-static {v0}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
