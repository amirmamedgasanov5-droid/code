.class public final LB4/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LB4/i;
.implements Ljava/io/Serializable;


# static fields
.field public static final I:LB4/j;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LB4/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LB4/j;->I:LB4/j;

    return-void
.end method


# virtual methods
.method public final hashCode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final l(LB4/h;)LB4/i;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final r(LB4/h;)LB4/g;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    return-object p2
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "EmptyCoroutineContext"

    return-object v0
.end method

.method public final u(LB4/i;)LB4/i;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method
