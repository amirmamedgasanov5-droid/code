.class public final LX4/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/e;


# instance fields
.field public final I:LX4/e;


# direct methods
.method public constructor <init>(LX4/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX4/d;->I:LX4/e;

    return-void
.end method


# virtual methods
.method public final c(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 3

    new-instance v0, Lkotlin/jvm/internal/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, LY4/b;->b:LZ4/u;

    iput-object v1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    new-instance v1, LM2/f0;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v0, p1, v2}, LM2/f0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object p1, p0, LX4/d;->I:LX4/e;

    invoke-interface {p1, v1, p2}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
