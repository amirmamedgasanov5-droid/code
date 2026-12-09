.class public final LV1/Q;
.super LV1/P;
.source "SourceFile"


# static fields
.field public static final q:LV1/V;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    invoke-static {}, LL2/h;->h()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object v0

    sput-object v0, LV1/Q;->q:LV1/V;

    return-void
.end method

.method public constructor <init>(LV1/V;LV1/Q;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2}, LV1/P;-><init>(LV1/V;LV1/P;)V

    return-void
.end method

.method public constructor <init>(LV1/V;Landroid/view/WindowInsets;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, LV1/P;-><init>(LV1/V;Landroid/view/WindowInsets;)V

    return-void
.end method


# virtual methods
.method public final d(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public g(I)LN1/b;
    .locals 1

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, LV1/U;->a(I)I

    move-result p1

    invoke-static {v0, p1}, LL2/h;->f(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p1}, LN1/b;->c(Landroid/graphics/Insets;)LN1/b;

    move-result-object p1

    return-object p1
.end method

.method public h(I)LN1/b;
    .locals 1

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, LV1/U;->a(I)I

    move-result p1

    invoke-static {v0, p1}, LL2/h;->w(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p1}, LN1/b;->c(Landroid/graphics/Insets;)LN1/b;

    move-result-object p1

    return-object p1
.end method

.method public q(I)Z
    .locals 1

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, LV1/U;->a(I)I

    move-result p1

    invoke-static {v0, p1}, LL2/h;->t(Landroid/view/WindowInsets;I)Z

    move-result p1

    return p1
.end method
