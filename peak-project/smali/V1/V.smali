.class public final LV1/V;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:LV1/V;


# instance fields
.field public final a:LV1/S;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    sget-object v0, LV1/Q;->q:LV1/V;

    sput-object v0, LV1/V;->b:LV1/V;

    goto :goto_0

    :cond_0
    sget-object v0, LV1/S;->b:LV1/V;

    sput-object v0, LV1/V;->b:LV1/V;

    :goto_0
    return-void
.end method

.method public constructor <init>(LV1/V;)V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_5

    .line 8
    iget-object p1, p1, LV1/V;->a:LV1/S;

    .line 9
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    instance-of v1, p1, LV1/Q;

    if-eqz v1, :cond_0

    .line 10
    new-instance v0, LV1/Q;

    move-object v1, p1

    check-cast v1, LV1/Q;

    invoke-direct {v0, p0, v1}, LV1/Q;-><init>(LV1/V;LV1/Q;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    goto :goto_0

    :cond_0
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    .line 11
    instance-of v1, p1, LV1/P;

    if-eqz v1, :cond_1

    .line 12
    new-instance v0, LV1/P;

    move-object v1, p1

    check-cast v1, LV1/P;

    invoke-direct {v0, p0, v1}, LV1/P;-><init>(LV1/V;LV1/P;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    goto :goto_0

    :cond_1
    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 13
    instance-of v0, p1, LV1/O;

    if-eqz v0, :cond_2

    .line 14
    new-instance v0, LV1/O;

    move-object v1, p1

    check-cast v1, LV1/O;

    invoke-direct {v0, p0, v1}, LV1/O;-><init>(LV1/V;LV1/O;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    goto :goto_0

    .line 15
    :cond_2
    instance-of v0, p1, LV1/N;

    if-eqz v0, :cond_3

    .line 16
    new-instance v0, LV1/N;

    move-object v1, p1

    check-cast v1, LV1/N;

    invoke-direct {v0, p0, v1}, LV1/N;-><init>(LV1/V;LV1/N;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    goto :goto_0

    .line 17
    :cond_3
    instance-of v0, p1, LV1/M;

    if-eqz v0, :cond_4

    .line 18
    new-instance v0, LV1/M;

    move-object v1, p1

    check-cast v1, LV1/M;

    invoke-direct {v0, p0, v1}, LV1/M;-><init>(LV1/V;LV1/M;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    goto :goto_0

    .line 19
    :cond_4
    new-instance v0, LV1/S;

    invoke-direct {v0, p0}, LV1/S;-><init>(LV1/V;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    .line 20
    :goto_0
    invoke-virtual {p1, p0}, LV1/S;->e(LV1/V;)V

    goto :goto_1

    .line 21
    :cond_5
    new-instance p1, LV1/S;

    invoke-direct {p1, p0}, LV1/S;-><init>(LV1/V;)V

    iput-object p1, p0, LV1/V;->a:LV1/S;

    :goto_1
    return-void
.end method

.method public constructor <init>(Landroid/view/WindowInsets;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 3
    new-instance v0, LV1/Q;

    invoke-direct {v0, p0, p1}, LV1/Q;-><init>(LV1/V;Landroid/view/WindowInsets;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    goto :goto_0

    :cond_0
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    .line 4
    new-instance v0, LV1/P;

    invoke-direct {v0, p0, p1}, LV1/P;-><init>(LV1/V;Landroid/view/WindowInsets;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    goto :goto_0

    :cond_1
    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 5
    new-instance v0, LV1/O;

    invoke-direct {v0, p0, p1}, LV1/O;-><init>(LV1/V;Landroid/view/WindowInsets;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    goto :goto_0

    .line 6
    :cond_2
    new-instance v0, LV1/N;

    invoke-direct {v0, p0, p1}, LV1/N;-><init>(LV1/V;Landroid/view/WindowInsets;)V

    iput-object v0, p0, LV1/V;->a:LV1/S;

    :goto_0
    return-void
.end method

.method public static a(LN1/b;IIII)LN1/b;
    .locals 5

    iget v0, p0, LN1/b;->a:I

    sub-int/2addr v0, p1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, LN1/b;->b:I

    sub-int/2addr v2, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, LN1/b;->c:I

    sub-int/2addr v3, p3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, LN1/b;->d:I

    sub-int/2addr v4, p4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ne v0, p1, :cond_0

    if-ne v2, p2, :cond_0

    if-ne v3, p3, :cond_0

    if-ne v1, p4, :cond_0

    return-object p0

    :cond_0
    invoke-static {v0, v2, v3, v1}, LN1/b;->b(IIII)LN1/b;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;
    .locals 2

    new-instance v0, LV1/V;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, p1}, LV1/V;-><init>(Landroid/view/WindowInsets;)V

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-static {p0}, LV1/s;->a(Landroid/view/View;)LV1/V;

    move-result-object p1

    iget-object v1, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v1, p1}, LV1/S;->t(LV1/V;)V

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {v1, p0}, LV1/S;->d(Landroid/view/View;)V

    :cond_0
    return-object v0
.end method


# virtual methods
.method public final b()Landroid/view/WindowInsets;
    .locals 2

    iget-object v0, p0, LV1/V;->a:LV1/S;

    instance-of v1, v0, LV1/M;

    if-eqz v1, :cond_0

    check-cast v0, LV1/M;

    iget-object v0, v0, LV1/M;->c:Landroid/view/WindowInsets;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    instance-of v0, p1, LV1/V;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    check-cast p1, LV1/V;

    iget-object p1, p1, LV1/V;->a:LV1/S;

    iget-object v0, p0, LV1/V;->a:LV1/S;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, LV1/V;->a:LV1/S;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, LV1/S;->hashCode()I

    move-result v0

    :goto_0
    return v0
.end method
