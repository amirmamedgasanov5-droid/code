.class public final LY4/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final I:LW4/o;


# direct methods
.method public constructor <init>(LW4/o;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY4/v;->I:LW4/o;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LY4/v;->I:LW4/o;

    check-cast v0, LW4/n;

    iget-object v0, v0, LW4/n;->L:LW4/c;

    invoke-interface {v0, p2, p1}, LW4/q;->j(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
