.class public final Lk0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li0/g;


# instance fields
.field public final a:LW4/c;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object v0

    iput-object v0, p0, Lk0/e;->a:LW4/c;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, Lk0/e;->a:LW4/c;

    invoke-interface {v1, v0}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
