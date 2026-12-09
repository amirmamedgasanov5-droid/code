.class public final Landroidx/compose/foundation/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LT/b0;

.field public final synthetic J:Z

.field public final synthetic K:Ljava/lang/String;

.field public final synthetic L:Lo1/g;

.field public final synthetic M:LK4/a;


# direct methods
.method public constructor <init>(LT/b0;ZLjava/lang/String;Lo1/g;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/b;->I:LT/b0;

    iput-boolean p2, p0, Landroidx/compose/foundation/b;->J:Z

    iput-object p3, p0, Landroidx/compose/foundation/b;->K:Ljava/lang/String;

    iput-object p4, p0, Landroidx/compose/foundation/b;->L:Lo1/g;

    iput-object p5, p0, Landroidx/compose/foundation/b;->M:LK4/a;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p1, -0x5af0b3b9

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne p1, p3, :cond_0

    new-instance p1, LW/i;

    invoke-direct {p1}, LW/i;-><init>()V

    invoke-virtual {p2, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    move-object v1, p1

    check-cast v1, LW/i;

    sget-object p1, LH0/n;->a:LH0/n;

    iget-object p3, p0, Landroidx/compose/foundation/b;->I:LT/b0;

    invoke-static {p1, v1, p3}, Landroidx/compose/foundation/c;->a(LH0/q;LW/i;LT/b0;)LH0/q;

    move-result-object p1

    new-instance p3, Landroidx/compose/foundation/ClickableElement;

    iget-boolean v4, p0, Landroidx/compose/foundation/b;->J:Z

    iget-object v7, p0, Landroidx/compose/foundation/b;->M:LK4/a;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v5, p0, Landroidx/compose/foundation/b;->K:Ljava/lang/String;

    iget-object v6, p0, Landroidx/compose/foundation/b;->L:Lo1/g;

    move-object v0, p3

    invoke-direct/range {v0 .. v7}, Landroidx/compose/foundation/ClickableElement;-><init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    invoke-interface {p1, p3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lv0/r;->p(Z)V

    return-object p1
.end method
