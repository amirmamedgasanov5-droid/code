.class public final Ls0/n;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ls0/o;


# direct methods
.method public synthetic constructor <init>(Ls0/o;I)V
    .locals 0

    iput p2, p0, Ls0/n;->I:I

    iput-object p1, p0, Ls0/n;->J:Ls0/o;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 8

    iget-object v0, p0, Ls0/n;->J:Ls0/o;

    iget v1, p0, Ls0/n;->I:I

    packed-switch v1, :pswitch_data_0

    sget-object v1, Ls0/x;->b:Lv0/B;

    invoke-static {v0, v1}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls0/v;

    if-nez v1, :cond_0

    iget-object v1, v0, Ls0/o;->c0:Lr0/x;

    if-eqz v1, :cond_2

    invoke-virtual {v0, v1}, Lg1/n;->l1(Lg1/m;)V

    goto :goto_1

    :cond_0
    iget-object v1, v0, Ls0/o;->c0:Lr0/x;

    if-nez v1, :cond_2

    new-instance v6, Lq/p;

    invoke-direct {v6, v0}, Lq/p;-><init>(Ljava/lang/Object;)V

    new-instance v7, Ls0/n;

    const/4 v1, 0x0

    invoke-direct {v7, v0, v1}, Ls0/n;-><init>(Ls0/o;I)V

    sget-object v1, Lr0/v;->a:LR/D0;

    sget-boolean v1, Lr0/B;->a:Z

    iget-object v3, v0, Ls0/o;->Y:LW/i;

    iget-boolean v4, v0, Ls0/o;->Z:Z

    iget v5, v0, Ls0/o;->a0:F

    if-eqz v1, :cond_1

    new-instance v1, Lr0/d;

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lr0/d;-><init>(LW/i;ZFLq/p;Ls0/n;)V

    goto :goto_0

    :cond_1
    new-instance v1, Lr0/b;

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lr0/x;-><init>(LW/i;ZFLq/p;Ls0/n;)V

    :goto_0
    invoke-virtual {v0, v1}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    iput-object v1, v0, Ls0/o;->c0:Lr0/x;

    :cond_2
    :goto_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    sget-object v1, Ls0/x;->b:Lv0/B;

    invoke-static {v0, v1}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls0/v;

    if-eqz v0, :cond_3

    iget-object v0, v0, Ls0/v;->b:Lr0/h;

    if-nez v0, :cond_4

    :cond_3
    sget-object v0, Ls0/w;->a:Lr0/h;

    :cond_4
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
