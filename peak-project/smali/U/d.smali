.class public final LU/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LK4/e;

.field public final synthetic J:Z

.field public final synthetic K:LH0/q;

.field public final synthetic L:LK4/f;

.field public final synthetic M:LK4/a;


# direct methods
.method public constructor <init>(LK4/e;ZLH0/q;LK4/f;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU/d;->I:LK4/e;

    iput-boolean p2, p0, LU/d;->J:Z

    iput-object p3, p0, LU/d;->K:LH0/q;

    iput-object p4, p0, LU/d;->L:LK4/f;

    iput-object p5, p0, LU/d;->M:LK4/a;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v2, p1

    check-cast v2, LU/c;

    move-object v6, p2

    check-cast v6, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-int/lit8 p2, p1, 0x6

    if-nez p2, :cond_1

    invoke-virtual {v6, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x4

    goto :goto_0

    :cond_0
    const/4 p2, 0x2

    :goto_0
    or-int/2addr p1, p2

    :cond_1
    and-int/lit8 p2, p1, 0x13

    const/16 p3, 0x12

    const/4 v0, 0x0

    if-eq p2, p3, :cond_2

    const/4 p2, 0x1

    goto :goto_1

    :cond_2
    move p2, v0

    :goto_1
    and-int/lit8 p3, p1, 0x1

    invoke-virtual {v6, p3, p2}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object p3, p0, LU/d;->I:LK4/e;

    invoke-interface {p3, v6, p2}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "Label must not be blank"

    invoke-static {p2}, LX/a;->c(Ljava/lang/String;)V

    :cond_3
    shl-int/lit8 p1, p1, 0x6

    and-int/lit16 v7, p1, 0x380

    iget-object v5, p0, LU/d;->M:LK4/a;

    iget-boolean v1, p0, LU/d;->J:Z

    iget-object v3, p0, LU/d;->K:LH0/q;

    iget-object v4, p0, LU/d;->L:LK4/f;

    invoke-static/range {v0 .. v7}, LU/j;->c(Ljava/lang/String;ZLU/c;LH0/q;LK4/f;LK4/a;Lv0/r;I)V

    goto :goto_2

    :cond_4
    invoke-virtual {v6}, Lv0/r;->U()V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
