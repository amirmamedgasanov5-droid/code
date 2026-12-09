.class public final LU4/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LB4/h;


# instance fields
.field public final I:Lkotlin/jvm/internal/l;

.field public final J:LB4/h;


# direct methods
.method public constructor <init>(LB4/h;LK4/c;)V
    .locals 1

    const-string v0, "baseKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p2, Lkotlin/jvm/internal/l;

    iput-object p2, p0, LU4/r;->I:Lkotlin/jvm/internal/l;

    instance-of p2, p1, LU4/r;

    if-eqz p2, :cond_0

    check-cast p1, LU4/r;

    iget-object p1, p1, LU4/r;->J:LB4/h;

    :cond_0
    iput-object p1, p0, LU4/r;->J:LB4/h;

    return-void
.end method
