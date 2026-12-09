.class public final Lm0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li0/g;


# instance fields
.field public final a:Lm0/e;

.field public final b:LW4/c;


# direct methods
.method public constructor <init>(Lm0/e;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm0/b;->a:Lm0/e;

    const/4 p1, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object p1

    iput-object p1, p0, Lm0/b;->b:LW4/c;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, Lm0/b;->b:LW4/c;

    invoke-interface {v1, v0}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
