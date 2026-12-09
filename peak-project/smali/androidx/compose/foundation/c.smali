.class public abstract Landroidx/compose/foundation/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LB2/a;

    const/16 v1, 0x17

    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Landroidx/compose/foundation/c;->a:Lv0/B;

    return-void
.end method

.method public static final a(LH0/q;LW/i;LT/b0;)LH0/q;
    .locals 2

    if-nez p2, :cond_0

    return-object p0

    :cond_0
    instance-of v0, p2, LT/g0;

    if-eqz v0, :cond_1

    new-instance v0, Landroidx/compose/foundation/IndicationModifierElement;

    check-cast p2, LT/g0;

    invoke-direct {v0, p1, p2}, Landroidx/compose/foundation/IndicationModifierElement;-><init>(LW/i;LT/g0;)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, LT/d0;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1, p1}, LT/d0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p0, v0}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object p0

    return-object p0
.end method
