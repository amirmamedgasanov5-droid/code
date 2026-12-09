.class public final LV1/K;
.super LV1/J;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, LV1/J;-><init>()V

    return-void
.end method

.method public constructor <init>(LV1/V;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, LV1/J;-><init>(LV1/V;)V

    return-void
.end method


# virtual methods
.method public c(ILN1/b;)V
    .locals 1

    iget-object v0, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    invoke-static {p1}, LV1/U;->a(I)I

    move-result p1

    invoke-virtual {p2}, LN1/b;->d()Landroid/graphics/Insets;

    move-result-object p2

    invoke-static {v0, p1, p2}, LL2/h;->p(Landroid/view/WindowInsets$Builder;ILandroid/graphics/Insets;)V

    return-void
.end method
