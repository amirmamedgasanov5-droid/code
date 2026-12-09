.class public final LY4/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LB4/i;


# instance fields
.field public final I:Ljava/lang/Throwable;

.field public final synthetic J:LB4/i;


# direct methods
.method public constructor <init>(LB4/i;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LY4/n;->I:Ljava/lang/Throwable;

    iput-object p1, p0, LY4/n;->J:LB4/i;

    return-void
.end method


# virtual methods
.method public final l(LB4/h;)LB4/i;
    .locals 1

    iget-object v0, p0, LY4/n;->J:LB4/i;

    invoke-interface {v0, p1}, LB4/i;->l(LB4/h;)LB4/i;

    move-result-object p1

    return-object p1
.end method

.method public final r(LB4/h;)LB4/g;
    .locals 1

    iget-object v0, p0, LY4/n;->J:LB4/i;

    invoke-interface {v0, p1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p1

    return-object p1
.end method

.method public final s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LY4/n;->J:LB4/i;

    invoke-interface {v0, p1, p2}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final u(LB4/i;)LB4/i;
    .locals 1

    iget-object v0, p0, LY4/n;->J:LB4/i;

    invoke-interface {v0, p1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    return-object p1
.end method
