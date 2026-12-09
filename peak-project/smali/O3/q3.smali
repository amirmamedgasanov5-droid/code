.class public final LO3/q3;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LO3/r4;

.field public final b:LO3/p3;

.field public final c:LO3/k3;


# direct methods
.method public synthetic constructor <init>(LB/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LO3/r4;

    iput-object v0, p0, LO3/q3;->a:LO3/r4;

    iget-object v0, p1, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LO3/p3;

    iput-object v0, p0, LO3/q3;->b:LO3/p3;

    iget-object p1, p1, LB/d;->L:Ljava/lang/Object;

    check-cast p1, LO3/k3;

    iput-object p1, p0, LO3/q3;->c:LO3/k3;

    return-void
.end method
