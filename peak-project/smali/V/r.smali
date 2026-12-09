.class public final LV/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/Q0;


# instance fields
.field public final a:LK4/c;

.field public final b:LV/q;

.field public final c:LT/q0;

.field public final d:Lv0/g0;

.field public final e:Lv0/g0;

.field public final f:Lv0/g0;


# direct methods
.method public constructor <init>(LK4/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV/r;->a:LK4/c;

    new-instance p1, LV/q;

    invoke-direct {p1, p0}, LV/q;-><init>(LV/r;)V

    iput-object p1, p0, LV/r;->b:LV/q;

    new-instance p1, LT/q0;

    invoke-direct {p1}, LT/q0;-><init>()V

    iput-object p1, p0, LV/r;->c:LT/q0;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LV/r;->d:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LV/r;->e:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LV/r;->f:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final b(F)F
    .locals 1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iget-object v0, p0, LV/r;->a:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    return p1
.end method

.method public final d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;
    .locals 2

    new-instance v0, LV/p;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, LV/p;-><init>(LV/r;LT/l0;LK4/e;LB4/d;)V

    invoke-static {v0, p3}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final e()Z
    .locals 1

    iget-object v0, p0, LV/r;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
