.class public abstract LV/V;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LV/U;

.field public static final b:LV/U;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LV/U;

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, LV/U;-><init>(ILB4/d;I)V

    sput-object v0, LV/V;->a:LV/U;

    new-instance v0, LV/U;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, LV/U;-><init>(ILB4/d;I)V

    sput-object v0, LV/V;->b:LV/U;

    return-void
.end method

.method public static a(LH0/q;LV/a0;LV/v0;ZLW/i;ZLK4/f;LK4/f;ZI)LH0/q;
    .locals 11

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, p3

    :goto_0
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    move-object v6, v1

    goto :goto_1

    :cond_1
    move-object v6, p4

    :goto_1
    and-int/lit8 v1, v0, 0x10

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    move v7, v2

    goto :goto_2

    :cond_2
    move/from16 v7, p5

    :goto_2
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_3

    sget-object v1, LV/V;->a:LV/U;

    move-object v8, v1

    goto :goto_3

    :cond_3
    move-object/from16 v8, p6

    :goto_3
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_4

    move v10, v2

    goto :goto_4

    :cond_4
    move/from16 v10, p8

    :goto_4
    new-instance v0, Landroidx/compose/foundation/gestures/DraggableElement;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v9, p7

    invoke-direct/range {v2 .. v10}, Landroidx/compose/foundation/gestures/DraggableElement;-><init>(LV/a0;LV/v0;ZLW/i;ZLK4/f;LK4/f;Z)V

    move-object v1, p0

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    return-object v0
.end method

.method public static final b(LK4/c;Lv0/r;)LV/a0;
    .locals 2

    invoke-static {p0, p1}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object p0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_0

    new-instance v0, LI2/h;

    const/16 v1, 0xc

    invoke-direct {v0, p0, v1}, LI2/h;-><init>(Lv0/Y;I)V

    new-instance p0, LV/l;

    invoke-direct {p0, v0}, LV/l;-><init>(LI2/h;)V

    invoke-virtual {p1, p0}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v0, p0

    :cond_0
    check-cast v0, LV/a0;

    return-object v0
.end method
