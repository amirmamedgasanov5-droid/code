.class public final LW/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LX4/E;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, LW4/a;->J:LW4/a;

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v3}, LX4/F;->a(IILW4/a;I)LX4/E;

    move-result-object v0

    iput-object v0, p0, LW/i;->a:LX4/E;

    return-void
.end method


# virtual methods
.method public final a(LW/h;LB4/d;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LW/i;->a:LX4/E;

    invoke-virtual {v0, p1, p2}, LX4/E;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final b(LW/h;)V
    .locals 1

    iget-object v0, p0, LW/i;->a:LX4/E;

    invoke-virtual {v0, p1}, LX4/E;->q(Ljava/lang/Object;)Z

    return-void
.end method
