.class public final Lc/i;
.super LO3/A4;
.source "SourceFile"


# instance fields
.field public final a:Lc/a;


# direct methods
.method public constructor <init>(Lc/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/i;->a:Lc/a;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lc/i;->a:Lc/a;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v0, Lc/a;->a:Le/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Le/e;->a(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Launcher has not been initialized"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
