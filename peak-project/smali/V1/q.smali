.class public final LV1/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public a:LV1/V;

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:LV1/h;


# direct methods
.method public constructor <init>(Landroid/view/View;LV1/h;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, LV1/q;->b:Landroid/view/View;

    iput-object p2, p0, LV1/q;->c:LV1/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, LV1/q;->a:LV1/V;

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 5

    invoke-static {p1, p2}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v2, p0, LV1/q;->c:LV1/h;

    const/16 v3, 0x1e

    if-ge v1, v3, :cond_0

    iget-object v4, p0, LV1/q;->b:Landroid/view/View;

    invoke-static {p2, v4}, LV1/r;->a(Landroid/view/WindowInsets;Landroid/view/View;)V

    iget-object p2, p0, LV1/q;->a:LV1/V;

    invoke-virtual {v0, p2}, LV1/V;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {v2, p1, v0}, LV1/h;->e(Landroid/view/View;LV1/V;)LV1/V;

    move-result-object p1

    invoke-virtual {p1}, LV1/V;->b()Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1

    :cond_0
    iput-object v0, p0, LV1/q;->a:LV1/V;

    invoke-interface {v2, p1, v0}, LV1/h;->e(Landroid/view/View;LV1/V;)LV1/V;

    move-result-object p2

    if-lt v1, v3, :cond_1

    invoke-virtual {p2}, LV1/V;->b()Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1

    :cond_1
    sget-object v0, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-static {p1}, LV1/p;->c(Landroid/view/View;)V

    invoke-virtual {p2}, LV1/V;->b()Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
