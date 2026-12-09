.class public final LD/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/A;


# instance fields
.field public final a:Lz/m;


# direct methods
.method public constructor <init>(Lz/m;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LD/b;->a:Lz/m;

    return-void
.end method


# virtual methods
.method public final a(LA/l;)V
    .locals 1

    iget-object v0, p0, LD/b;->a:Lz/m;

    invoke-interface {v0, p1}, Lz/m;->a(LA/l;)V

    return-void
.end method

.method public final b()Lz/d0;
    .locals 1

    iget-object v0, p0, LD/b;->a:Lz/m;

    invoke-interface {v0}, Lz/m;->b()Lz/d0;

    move-result-object v0

    return-object v0
.end method

.method public final c()J
    .locals 2

    iget-object v0, p0, LD/b;->a:Lz/m;

    invoke-interface {v0}, Lz/m;->c()J

    move-result-wide v0

    return-wide v0
.end method

.method public final d()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
