.class public final Lh1/A0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LH0/s;


# instance fields
.field public final I:Lv0/c0;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv0/c0;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, Lv0/c0;-><init>(F)V

    iput-object v0, p0, Lh1/A0;->I:Lv0/c0;

    return-void
.end method


# virtual methods
.method public final l(LB4/h;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->b(LB4/g;LB4/h;)LB4/i;

    move-result-object p1

    return-object p1
.end method

.method public final n()F
    .locals 1

    iget-object v0, p0, Lh1/A0;->I:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    return v0
.end method

.method public final r(LB4/h;)LB4/g;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->a(LB4/g;LB4/h;)LB4/g;

    move-result-object p1

    return-object p1
.end method

.method public final s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-interface {p1, p2, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final u(LB4/i;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object p1

    return-object p1
.end method
