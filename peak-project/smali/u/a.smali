.class public final Lu/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Z


# direct methods
.method public constructor <init>(Lq/p;Lq/p;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-class v0, Lt/E;

    invoke-virtual {p2, v0}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p2

    iput-boolean p2, p0, Lu/a;->a:Z

    const-class p2, Lt/z;

    invoke-virtual {p1, p2}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p2

    iput-boolean p2, p0, Lu/a;->b:Z

    const-class p2, Lt/i;

    invoke-virtual {p1, p2}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p1

    iput-boolean p1, p0, Lu/a;->c:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)V
    .locals 1

    iget-boolean v0, p0, Lu/a;->a:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lu/a;->b:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lu/a;->c:Z

    if-eqz v0, :cond_2

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/D;

    invoke-virtual {v0}, Lz/D;->a()V

    goto :goto_0

    :cond_1
    const-string p1, "ForceCloseDeferrableSurface"

    const-string v0, "deferrableSurface closed"

    invoke-static {p1, v0}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method
