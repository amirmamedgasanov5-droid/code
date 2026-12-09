.class public final LV/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/a0;


# instance fields
.field public final a:LI2/h;

.field public final b:LV/k;

.field public final c:LT/q0;


# direct methods
.method public constructor <init>(LI2/h;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV/l;->a:LI2/h;

    new-instance p1, LV/k;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, LV/k;-><init>(LV/a0;I)V

    iput-object p1, p0, LV/l;->b:LV/k;

    new-instance p1, LT/q0;

    invoke-direct {p1}, LT/q0;-><init>()V

    iput-object p1, p0, LV/l;->c:LT/q0;

    return-void
.end method


# virtual methods
.method public final a(LV/W;LV/S;)Ljava/lang/Object;
    .locals 2

    new-instance v0, LV/j;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, LV/j;-><init>(LV/l;LV/W;LB4/d;)V

    invoke-static {v0, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
