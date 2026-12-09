.class public final synthetic LP2/Q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LL2/j;

.field public final synthetic J:LU4/w;

.field public final synthetic K:LF0/v;

.field public final synthetic L:LY2/h;

.field public final synthetic M:LK4/c;

.field public final synthetic N:I


# direct methods
.method public synthetic constructor <init>(LL2/j;LU4/w;LF0/v;LY2/h;LK4/c;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/Q;->I:LL2/j;

    iput-object p2, p0, LP2/Q;->J:LU4/w;

    iput-object p3, p0, LP2/Q;->K:LF0/v;

    iput-object p4, p0, LP2/Q;->L:LY2/h;

    iput-object p5, p0, LP2/Q;->M:LK4/c;

    iput p6, p0, LP2/Q;->N:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, LP2/Q;->I:LL2/j;

    invoke-virtual {v0}, LL2/j;->a()V

    new-instance v0, LP2/U;

    iget-object v2, p0, LP2/Q;->K:LF0/v;

    iget-object v3, p0, LP2/Q;->L:LY2/h;

    iget-object v4, p0, LP2/Q;->M:LK4/c;

    iget v5, p0, LP2/Q;->N:I

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, LP2/U;-><init>(LF0/v;LY2/h;LK4/c;ILB4/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, LP2/Q;->J:LU4/w;

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
