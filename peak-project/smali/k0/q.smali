.class public final Lk0/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lk0/q;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lk0/q;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lk0/q;->a:Lk0/q;

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/Drawable;Lv0/r;I)V
    .locals 5

    const v0, 0xf5caf94

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v1, :cond_2

    move v1, v4

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    and-int/2addr v0, v4

    invoke-virtual {p2, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, LH0/n;->a:LH0/n;

    sget v1, LU/f;->j:F

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_3

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v2, v1, :cond_4

    :cond_3
    new-instance v2, Lf0/a;

    const/4 v1, 0x2

    invoke-direct {v2, v1, p1}, Lf0/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v2, LK4/c;

    invoke-static {v0, v2}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-static {v0, p2, v3}, LY/l;->a(LH0/q;Lv0/r;I)V

    goto :goto_3

    :cond_5
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_6

    new-instance v0, LD0/e;

    const/16 v1, 0x10

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method

.method public final b(Landroid/graphics/drawable/Icon;Lv0/r;I)V
    .locals 4

    const v0, 0x7e274b59

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p2, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_5

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v3, v2, :cond_6

    :cond_5
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v3, Landroid/graphics/drawable/Drawable;

    if-nez v3, :cond_8

    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_7

    new-instance v0, Lk0/p;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p3, v1}, Lk0/p;-><init>(Lk0/q;Landroid/graphics/drawable/Icon;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_7
    return-void

    :cond_8
    and-int/lit8 v0, v0, 0x70

    invoke-virtual {p0, v3, p2, v0}, Lk0/q;->a(Landroid/graphics/drawable/Drawable;Lv0/r;I)V

    goto :goto_4

    :cond_9
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_a

    new-instance v0, Lk0/p;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p3, v1}, Lk0/p;-><init>(Lk0/q;Landroid/graphics/drawable/Icon;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method
