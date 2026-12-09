.class public final Ls/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ls/e;


# direct methods
.method public constructor <init>(Ls/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls/g;->a:Ls/e;

    return-void
.end method

.method public static a(Ljava/lang/Object;)Ls/g;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    new-instance v0, Ls/g;

    new-instance v1, Ls/f;

    invoke-direct {v1, p0}, Ls/e;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Ls/g;-><init>(Ls/e;)V

    return-object v0

    :cond_1
    new-instance v0, Ls/g;

    new-instance v1, Ls/e;

    invoke-direct {v1, p0}, Ls/e;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Ls/g;-><init>(Ls/e;)V

    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Ls/g;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    check-cast p1, Ls/g;

    iget-object p1, p1, Ls/g;->a:Ls/e;

    iget-object v0, p0, Ls/g;->a:Ls/e;

    invoke-virtual {v0, p1}, Ls/e;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Ls/g;->a:Ls/e;

    invoke-virtual {v0}, Ls/e;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Ls/g;->a:Ls/e;

    invoke-virtual {v0}, Ls/e;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
