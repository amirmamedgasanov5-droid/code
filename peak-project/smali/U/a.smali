.class public final LU/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# static fields
.field public static final I:LU/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LU/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LU/a;->I:LU/a;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, LU/c;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr p3, v0

    :cond_1
    and-int/lit8 v0, p3, 0x13

    const/16 v1, 0x12

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_2

    move v0, v3

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    and-int/2addr p3, v3

    invoke-virtual {p2, p3, v0}, Lv0/r;->R(IZ)Z

    move-result p3

    if-eqz p3, :cond_3

    sget-object p3, LH0/n;->a:LH0/n;

    sget v0, LU/f;->l:F

    const/4 v1, 0x0

    invoke-static {v1, v0, v3, p3}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object p3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p3, v0}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object p3

    sget v0, LU/f;->k:F

    invoke-static {p3, v0}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object p3

    iget-wide v0, p1, LU/c;->c:J

    sget-object p1, LO0/q;->a:LO0/L;

    invoke-static {p3, v0, v1, p1}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object p1

    invoke-static {p1, p2, v2}, LY/l;->a(LH0/q;Lv0/r;I)V

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
