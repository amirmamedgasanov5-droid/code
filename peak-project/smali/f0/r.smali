.class public final synthetic Lf0/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Lf0/T;

.field public final synthetic J:LM0/r;

.field public final synthetic K:Z

.field public final synthetic L:Z

.field public final synthetic M:Lq0/Z;

.field public final synthetic N:LV1/g;


# direct methods
.method public synthetic constructor <init>(Lf0/T;LM0/r;ZZLq0/Z;LV1/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/r;->I:Lf0/T;

    iput-object p2, p0, Lf0/r;->J:LM0/r;

    iput-boolean p3, p0, Lf0/r;->K:Z

    iput-boolean p4, p0, Lf0/r;->L:Z

    iput-object p5, p0, Lf0/r;->M:Lq0/Z;

    iput-object p6, p0, Lf0/r;->N:LV1/g;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, LN0/b;

    iget-object v0, p0, Lf0/r;->I:Lf0/T;

    invoke-virtual {v0}, Lf0/T;->b()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lf0/r;->J:LM0/r;

    invoke-static {v1}, LM0/r;->b(LM0/r;)V

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, Lf0/r;->K:Z

    if-nez v1, :cond_1

    iget-object v1, v0, Lf0/T;->c:Lh1/J0;

    if-eqz v1, :cond_1

    check-cast v1, Lh1/o0;

    invoke-virtual {v1}, Lh1/o0;->b()V

    :cond_1
    :goto_0
    invoke-virtual {v0}, Lf0/T;->b()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lf0/r;->L:Z

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lf0/T;->a()Lf0/G;

    move-result-object v1

    sget-object v2, Lf0/G;->J:Lf0/G;

    if-eq v1, v2, :cond_2

    invoke-virtual {v0}, Lf0/T;->d()Lf0/v0;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-wide v2, p1, LN0/b;->a:J

    const/4 p1, 0x1

    invoke-virtual {v1, v2, v3, p1}, Lf0/v0;->b(JZ)I

    move-result p1

    iget-object v1, p0, Lf0/r;->N:LV1/g;

    invoke-virtual {v1, p1}, LV1/g;->b(I)I

    iget-object v1, v0, Lf0/T;->d:Lk/t;

    iget-object v1, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Lw1/u;

    invoke-static {p1, p1}, Lr1/D;->b(II)J

    move-result-wide v2

    const/4 p1, 0x0

    const/4 v4, 0x5

    invoke-static {v1, p1, v2, v3, v4}, Lw1/u;->a(Lw1/u;Lr1/g;JI)Lw1/u;

    move-result-object p1

    iget-object v1, v0, Lf0/T;->v:Lf0/q;

    invoke-virtual {v1, p1}, Lf0/q;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, v0, Lf0/T;->a:Lf0/c0;

    iget-object p1, p1, Lf0/c0;->a:Lr1/g;

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3

    sget-object p1, Lf0/G;->K:Lf0/G;

    iget-object v0, v0, Lf0/T;->k:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lf0/r;->M:Lq0/Z;

    invoke-virtual {v0, p1}, Lq0/Z;->g(LN0/b;)V

    :cond_3
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
