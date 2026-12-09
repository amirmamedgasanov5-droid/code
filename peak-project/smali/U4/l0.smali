.class public final LU4/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU4/G;
.implements LU4/j;


# static fields
.field public static final I:LU4/l0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LU4/l0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LU4/l0;->I:LU4/l0;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    return-void
.end method

.method public final b(Ljava/lang/Throwable;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final getParent()LU4/Y;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "NonDisposableHandle"

    return-object v0
.end method
