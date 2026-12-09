.class public final LL2/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/q;


# instance fields
.field public final synthetic a:LY/q;

.field public final b:F


# direct methods
.method public constructor <init>(LY/q;F)V
    .locals 1

    const-string v0, "box"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/f;->a:LY/q;

    iput p2, p0, LL2/f;->b:F

    return-void
.end method


# virtual methods
.method public final a()F
    .locals 1

    iget-object v0, p0, LL2/f;->a:LY/q;

    invoke-interface {v0}, LY/q;->a()F

    move-result v0

    return v0
.end method

.method public final b()F
    .locals 1

    iget-object v0, p0, LL2/f;->a:LY/q;

    invoke-interface {v0}, LY/q;->b()F

    move-result v0

    return v0
.end method

.method public final c(LH0/q;LH0/h;)LH0/q;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/f;->a:LY/q;

    invoke-interface {v0, p1, p2}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object p1

    return-object p1
.end method
