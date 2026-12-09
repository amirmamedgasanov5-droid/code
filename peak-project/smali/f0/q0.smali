.class public final Lf0/q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/Q0;


# instance fields
.field public final synthetic a:LV/Q0;

.field public final b:Lv0/E;

.field public final c:Lv0/E;


# direct methods
.method public constructor <init>(LV/Q0;Lf0/s0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/q0;->a:LV/Q0;

    new-instance p1, Lf0/p0;

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lf0/p0;-><init>(Lf0/s0;I)V

    invoke-static {p1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    iput-object p1, p0, Lf0/q0;->b:Lv0/E;

    new-instance p1, Lf0/p0;

    const/4 v0, 0x1

    invoke-direct {p1, p2, v0}, Lf0/p0;-><init>(Lf0/s0;I)V

    invoke-static {p1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    iput-object p1, p0, Lf0/q0;->c:Lv0/E;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-object v0, p0, Lf0/q0;->b:Lv0/E;

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final b(F)F
    .locals 1

    iget-object v0, p0, Lf0/q0;->a:LV/Q0;

    invoke-interface {v0, p1}, LV/Q0;->b(F)F

    move-result p1

    return p1
.end method

.method public final c()Z
    .locals 1

    iget-object v0, p0, Lf0/q0;->c:Lv0/E;

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lf0/q0;->a:LV/Q0;

    invoke-interface {v0, p1, p2, p3}, LV/Q0;->d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final e()Z
    .locals 1

    iget-object v0, p0, Lf0/q0;->a:LV/Q0;

    invoke-interface {v0}, LV/Q0;->e()Z

    move-result v0

    return v0
.end method
