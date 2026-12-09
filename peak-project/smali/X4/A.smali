.class public final LX4/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/N;
.implements LX4/e;
.implements LY4/o;


# instance fields
.field public final synthetic I:LX4/z;


# direct methods
.method public constructor <init>(LX4/z;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX4/A;->I:LX4/z;

    return-void
.end method


# virtual methods
.method public final a(LB4/i;ILW4/a;)LX4/e;
    .locals 1

    if-ltz p2, :cond_0

    const/4 v0, 0x2

    if-ge p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x2

    if-ne p2, v0, :cond_1

    :goto_0
    sget-object v0, LW4/a;->J:LW4/a;

    if-ne p3, v0, :cond_1

    move-object p1, p0

    goto :goto_1

    :cond_1
    invoke-static {p0, p1, p2, p3}, LX4/F;->i(LX4/B;LB4/i;ILW4/a;)LX4/e;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public final c(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LX4/A;->I:LX4/z;

    check-cast v0, LX4/P;

    invoke-virtual {v0, p1, p2}, LX4/P;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LX4/A;->I:LX4/z;

    check-cast v0, LX4/P;

    invoke-virtual {v0}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
