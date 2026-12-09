.class public final Ll0/h;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/l;
.implements Lm0/e;


# instance fields
.field public Y:LC/f;

.field public Z:Lq0/O;

.field public a0:Lq0/P;

.field public b0:Lf0/n;

.field public c0:LU4/o0;

.field public final d0:Lv0/E;

.field public e0:LN0/c;


# direct methods
.method public constructor <init>(LC/f;Lq0/O;Lq0/P;Lf0/n;)V
    .locals 0

    invoke-direct {p0}, Lg1/n;-><init>()V

    iput-object p1, p0, Ll0/h;->Y:LC/f;

    iput-object p2, p0, Ll0/h;->Z:Lq0/O;

    iput-object p3, p0, Ll0/h;->a0:Lq0/P;

    iput-object p4, p0, Ll0/h;->b0:Lf0/n;

    new-instance p1, LA2/e;

    const/16 p2, 0x19

    invoke-direct {p1, p2, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    iput-object p1, p0, Ll0/h;->d0:Lv0/E;

    sget-object p1, LN0/c;->e:LN0/c;

    iput-object p1, p0, Ll0/h;->e0:LN0/c;

    return-void
.end method


# virtual methods
.method public final N0()Li0/c;
    .locals 1

    iget-object v0, p0, Ll0/h;->d0:Lv0/E;

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li0/c;

    return-object v0
.end method

.method public final T0(Le1/v;)LN0/c;
    .locals 1

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    iget-object p1, p0, Ll0/h;->e0:LN0/c;

    return-object p1

    :cond_0
    iget-object v0, p0, Ll0/h;->b0:Lf0/n;

    invoke-virtual {v0, p1}, Lf0/n;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LN0/c;

    iput-object p1, p0, Ll0/h;->e0:LN0/c;

    return-object p1
.end method

.method public final c1()V
    .locals 1

    iget-object v0, p0, Ll0/h;->Y:LC/f;

    iput-object p0, v0, LC/f;->J:Ljava/lang/Object;

    return-void
.end method

.method public final d0(Le1/v;)J
    .locals 2

    invoke-virtual {p0, p1}, Ll0/h;->T0(Le1/v;)LN0/c;

    move-result-object p1

    invoke-virtual {p1}, LN0/c;->d()J

    move-result-wide v0

    return-wide v0
.end method

.method public final d1()V
    .locals 2

    iget-object v0, p0, Ll0/h;->Y:LC/f;

    const/4 v1, 0x0

    iput-object v1, v0, LC/f;->J:Ljava/lang/Object;

    return-void
.end method
