.class public abstract Landroidx/compose/foundation/gestures/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/F0;

.field public static final b:LV/C0;

.field public static final c:LV/B0;

.field public static final d:LV/D0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LR/F0;

    const/16 v1, 0x1a

    invoke-direct {v0, v1}, LR/F0;-><init>(I)V

    sput-object v0, Landroidx/compose/foundation/gestures/a;->a:LR/F0;

    new-instance v0, LV/C0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/compose/foundation/gestures/a;->b:LV/C0;

    new-instance v0, LV/B0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/compose/foundation/gestures/a;->c:LV/B0;

    new-instance v0, LV/D0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/compose/foundation/gestures/a;->d:LV/D0;

    return-void
.end method

.method public static final a(LV/X0;JLD4/c;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p3, LV/E0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LV/E0;

    iget v1, v0, LV/E0;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/E0;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/E0;

    invoke-direct {v0, p3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p3, v0, LV/E0;->N:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/E0;->O:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, LV/E0;->M:Lkotlin/jvm/internal/r;

    iget-object p1, v0, LV/E0;->L:LV/X0;

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p3, p0

    move-object p0, p1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p3, Lkotlin/jvm/internal/r;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    sget-object v2, LT/l0;->I:LT/l0;

    new-instance v10, LV/F0;

    const/4 v9, 0x0

    move-object v4, v10

    move-object v5, p0

    move-wide v6, p1

    move-object v8, p3

    invoke-direct/range {v4 .. v9}, LV/F0;-><init>(LV/X0;JLkotlin/jvm/internal/r;LB4/d;)V

    iput-object p0, v0, LV/E0;->L:LV/X0;

    iput-object p3, v0, LV/E0;->M:Lkotlin/jvm/internal/r;

    iput v3, v0, LV/E0;->O:I

    invoke-virtual {p0, v2, v10, v0}, LV/X0;->f(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    iget p1, p3, Lkotlin/jvm/internal/r;->I:F

    invoke-virtual {p0, p1}, LV/X0;->h(F)J

    move-result-wide p0

    new-instance v1, LN0/b;

    invoke-direct {v1, p0, p1}, LN0/b;-><init>(J)V

    :goto_2
    return-object v1
.end method

.method public static b(Lf0/q0;LV/v0;ZZLW/i;)LH0/q;
    .locals 9

    new-instance v8, Landroidx/compose/foundation/gestures/ScrollableElement;

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v7}, Landroidx/compose/foundation/gestures/ScrollableElement;-><init>(Lf0/q0;LV/v0;ZZLV/n;LW/i;LV/c;)V

    return-object v8
.end method
