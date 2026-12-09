.class public abstract Lx2/K;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lx2/I;

.field public static final b:Lx2/I;

.field public static final c:Lx2/I;

.field public static final d:Lx2/I;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lx2/I;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lx2/I;-><init>(IZ)V

    sput-object v0, Lx2/K;->a:Lx2/I;

    const/4 v0, 0x1

    new-instance v2, Lx2/I;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v1}, Lx2/I;-><init>(IZ)V

    sput-object v2, Lx2/K;->b:Lx2/I;

    new-instance v2, Lx2/I;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v1}, Lx2/I;-><init>(IZ)V

    sput-object v2, Lx2/K;->c:Lx2/I;

    new-instance v1, Lx2/I;

    const/4 v2, 0x3

    invoke-direct {v1, v2, v0}, Lx2/I;-><init>(IZ)V

    sput-object v1, Lx2/K;->d:Lx2/I;

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/String;Landroid/os/Bundle;)Ljava/lang/Object;
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public c(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p2}, Lx2/K;->d(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public abstract d(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract e(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;)V
.end method

.method public f(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lx2/K;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
