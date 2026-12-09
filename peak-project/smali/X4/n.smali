.class public final LX4/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/e;


# instance fields
.field public final synthetic I:LY4/m;

.field public final synthetic J:LX4/L;


# direct methods
.method public constructor <init>(LY4/m;LX4/L;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX4/n;->I:LY4/m;

    iput-object p2, p0, LX4/n;->J:LX4/L;

    return-void
.end method


# virtual methods
.method public final c(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 4

    new-instance v0, Lkotlin/jvm/internal/q;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LM2/f0;

    iget-object v2, p0, LX4/n;->J:LX4/L;

    const/4 v3, 0x3

    invoke-direct {v1, v0, p1, v2, v3}, LM2/f0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object p1, p0, LX4/n;->I:LY4/m;

    invoke-virtual {p1, v1, p2}, LY4/h;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
