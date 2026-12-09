.class public final Lv0/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/x0;


# instance fields
.field public final I:LU4/w;


# direct methods
.method public constructor <init>(LU4/w;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/A;->I:LU4/w;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Lv0/A;->I:LU4/w;

    instance-of v1, v0, Lv0/A0;

    if-eqz v1, :cond_0

    check-cast v0, Lv0/A0;

    invoke-virtual {v0}, Lv0/A0;->c()V

    goto :goto_0

    :cond_0
    new-instance v1, Lv0/J;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lv0/J;-><init>(I)V

    invoke-static {v0, v1}, LU4/y;->c(LU4/w;Ljava/util/concurrent/CancellationException;)V

    :goto_0
    return-void
.end method

.method public final b()V
    .locals 0

    return-void
.end method

.method public final e()V
    .locals 3

    iget-object v0, p0, Lv0/A;->I:LU4/w;

    instance-of v1, v0, Lv0/A0;

    if-eqz v1, :cond_0

    check-cast v0, Lv0/A0;

    invoke-virtual {v0}, Lv0/A0;->c()V

    goto :goto_0

    :cond_0
    new-instance v1, Lv0/J;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lv0/J;-><init>(I)V

    invoke-static {v0, v1}, LU4/y;->c(LU4/w;Ljava/util/concurrent/CancellationException;)V

    :goto_0
    return-void
.end method
