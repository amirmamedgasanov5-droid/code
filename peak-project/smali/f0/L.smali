.class public final Lf0/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf0/K;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lf0/L;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/KeyEvent;)Lf0/J;
    .locals 10

    const/4 v0, 0x0

    iget v1, p0, Lf0/L;->I:I

    packed-switch v1, :pswitch_data_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-static {v1}, LO3/j4;->a(I)J

    move-result-wide v1

    sget-wide v3, Lf0/a0;->i:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v0, Lf0/J;->y0:Lf0/J;

    goto :goto_0

    :cond_0
    sget-wide v3, Lf0/a0;->j:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v0, Lf0/J;->z0:Lf0/J;

    goto :goto_0

    :cond_1
    sget-wide v3, Lf0/a0;->k:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v0, Lf0/J;->q0:Lf0/J;

    goto :goto_0

    :cond_2
    sget-wide v3, Lf0/a0;->l:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object v0, Lf0/J;->r0:Lf0/J;

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-static {v1}, LO3/j4;->a(I)J

    move-result-wide v1

    sget-wide v3, Lf0/a0;->i:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v0, Lf0/J;->R:Lf0/J;

    goto :goto_0

    :cond_4
    sget-wide v3, Lf0/a0;->j:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v0, Lf0/J;->S:Lf0/J;

    goto :goto_0

    :cond_5
    sget-wide v3, Lf0/a0;->k:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_6

    sget-object v0, Lf0/J;->Y:Lf0/J;

    goto :goto_0

    :cond_6
    sget-wide v3, Lf0/a0;->l:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object v0, Lf0/J;->Z:Lf0/J;

    :cond_7
    :goto_0
    if-nez v0, :cond_8

    sget-object v0, Lf0/N;->a:Lh4/c;

    invoke-virtual {v0, p1}, Lh4/c;->a(Landroid/view/KeyEvent;)Lf0/J;

    move-result-object v0

    :cond_8
    return-object v0

    :pswitch_0
    sget v1, Lf0/M;->J:I

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v1

    sget-object v2, Lf0/J;->E0:Lf0/J;

    if-eqz v1, :cond_9

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, LO3/j4;->a(I)J

    move-result-wide v3

    sget-wide v5, Lf0/a0;->g:J

    invoke-static {v3, v4, v5, v6}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_2b

    :goto_1
    move-object v0, v2

    goto/16 :goto_6

    :cond_9
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v1

    sget-object v3, Lf0/J;->a0:Lf0/J;

    sget-object v4, Lf0/J;->c0:Lf0/J;

    sget-object v5, Lf0/J;->b0:Lf0/J;

    if-eqz v1, :cond_10

    invoke-static {p1}, LY0/c;->a(Landroid/view/KeyEvent;)J

    move-result-wide v6

    sget-wide v8, Lf0/a0;->b:J

    invoke-static {v6, v7, v8, v9}, LY0/a;->a(JJ)Z

    move-result p1

    if-nez p1, :cond_f

    sget-wide v8, Lf0/a0;->r:J

    invoke-static {v6, v7, v8, v9}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_4

    :cond_a
    sget-wide v8, Lf0/a0;->d:J

    invoke-static {v6, v7, v8, v9}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_b

    :goto_2
    move-object v0, v5

    goto/16 :goto_6

    :cond_b
    sget-wide v8, Lf0/a0;->f:J

    invoke-static {v6, v7, v8, v9}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_c

    :goto_3
    move-object v0, v4

    goto/16 :goto_6

    :cond_c
    sget-wide v3, Lf0/a0;->a:J

    invoke-static {v6, v7, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_d

    sget-object v0, Lf0/J;->j0:Lf0/J;

    goto/16 :goto_6

    :cond_d
    sget-wide v3, Lf0/a0;->e:J

    invoke-static {v6, v7, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_1

    :cond_e
    sget-wide v1, Lf0/a0;->g:J

    invoke-static {v6, v7, v1, v2}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_2b

    sget-object v0, Lf0/J;->D0:Lf0/J;

    goto/16 :goto_6

    :cond_f
    :goto_4
    move-object v0, v3

    goto/16 :goto_6

    :cond_10
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v1

    if-eqz v1, :cond_11

    goto/16 :goto_6

    :cond_11
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, LO3/j4;->a(I)J

    move-result-wide v1

    sget-wide v3, Lf0/a0;->i:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_12

    sget-object v0, Lf0/J;->k0:Lf0/J;

    goto/16 :goto_6

    :cond_12
    sget-wide v3, Lf0/a0;->j:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_13

    sget-object v0, Lf0/J;->l0:Lf0/J;

    goto/16 :goto_6

    :cond_13
    sget-wide v3, Lf0/a0;->k:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_14

    sget-object v0, Lf0/J;->m0:Lf0/J;

    goto/16 :goto_6

    :cond_14
    sget-wide v3, Lf0/a0;->l:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_15

    sget-object v0, Lf0/J;->n0:Lf0/J;

    goto/16 :goto_6

    :cond_15
    sget-wide v3, Lf0/a0;->n:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_16

    sget-object v0, Lf0/J;->o0:Lf0/J;

    goto/16 :goto_6

    :cond_16
    sget-wide v3, Lf0/a0;->o:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_17

    sget-object v0, Lf0/J;->p0:Lf0/J;

    goto/16 :goto_6

    :cond_17
    sget-wide v3, Lf0/a0;->p:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_18

    sget-object v0, Lf0/J;->w0:Lf0/J;

    goto/16 :goto_6

    :cond_18
    sget-wide v3, Lf0/a0;->q:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_19

    sget-object v0, Lf0/J;->x0:Lf0/J;

    goto/16 :goto_6

    :cond_19
    sget-wide v3, Lf0/a0;->r:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_2b

    goto/16 :goto_2

    :cond_1a
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, LO3/j4;->a(I)J

    move-result-wide v1

    sget-wide v6, Lf0/a0;->i:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_1b

    sget-object v0, Lf0/J;->J:Lf0/J;

    goto/16 :goto_6

    :cond_1b
    sget-wide v6, Lf0/a0;->j:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_1c

    sget-object v0, Lf0/J;->K:Lf0/J;

    goto/16 :goto_6

    :cond_1c
    sget-wide v6, Lf0/a0;->k:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_1d

    sget-object v0, Lf0/J;->T:Lf0/J;

    goto/16 :goto_6

    :cond_1d
    sget-wide v6, Lf0/a0;->l:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_1e

    sget-object v0, Lf0/J;->U:Lf0/J;

    goto/16 :goto_6

    :cond_1e
    sget-wide v6, Lf0/a0;->m:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_1f

    sget-object v0, Lf0/J;->V:Lf0/J;

    goto/16 :goto_6

    :cond_1f
    sget-wide v6, Lf0/a0;->n:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_20

    sget-object v0, Lf0/J;->W:Lf0/J;

    goto/16 :goto_6

    :cond_20
    sget-wide v6, Lf0/a0;->o:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_21

    sget-object v0, Lf0/J;->X:Lf0/J;

    goto/16 :goto_6

    :cond_21
    sget-wide v6, Lf0/a0;->p:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_22

    sget-object v0, Lf0/J;->P:Lf0/J;

    goto :goto_6

    :cond_22
    sget-wide v6, Lf0/a0;->q:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_23

    sget-object v0, Lf0/J;->Q:Lf0/J;

    goto :goto_6

    :cond_23
    sget-wide v6, Lf0/a0;->s:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-nez p1, :cond_2a

    sget-wide v6, Lf0/a0;->t:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_24

    goto :goto_5

    :cond_24
    sget-wide v6, Lf0/a0;->u:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_25

    sget-object v0, Lf0/J;->d0:Lf0/J;

    goto :goto_6

    :cond_25
    sget-wide v6, Lf0/a0;->v:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_26

    sget-object v0, Lf0/J;->e0:Lf0/J;

    goto :goto_6

    :cond_26
    sget-wide v6, Lf0/a0;->w:J

    invoke-static {v1, v2, v6, v7}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_27

    goto/16 :goto_2

    :cond_27
    sget-wide v5, Lf0/a0;->x:J

    invoke-static {v1, v2, v5, v6}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_28

    goto/16 :goto_3

    :cond_28
    sget-wide v4, Lf0/a0;->y:J

    invoke-static {v1, v2, v4, v5}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_29

    goto/16 :goto_4

    :cond_29
    sget-wide v3, Lf0/a0;->z:J

    invoke-static {v1, v2, v3, v4}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_2b

    sget-object v0, Lf0/J;->C0:Lf0/J;

    goto :goto_6

    :cond_2a
    :goto_5
    sget-object v0, Lf0/J;->B0:Lf0/J;

    :cond_2b
    :goto_6
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
