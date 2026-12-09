.class public final LV2/x0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La2/k;


# instance fields
.field public final synthetic a:LU4/g;


# direct methods
.method public synthetic constructor <init>(LU4/g;)V
    .locals 0

    iput-object p1, p0, LV2/x0;->a:LU4/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lb2/e;

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LV2/x0;->a:LU4/g;

    invoke-virtual {v0}, LU4/g;->u()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public b(Ljava/lang/Object;)V
    .locals 2

    check-cast p1, La2/r;

    const-string v0, "result"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LV2/x0;->a:LU4/g;

    invoke-virtual {v0}, LU4/g;->u()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
