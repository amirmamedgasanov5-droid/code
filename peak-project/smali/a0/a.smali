.class public final La0/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public b:I

.field public c:Lb0/M;

.field public d:Z

.field public e:I

.field public f:F


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, La0/a;->a:I

    const/4 p1, -0x1

    iput p1, p0, La0/a;->b:I

    iput p1, p0, La0/a;->e:I

    return-void
.end method

.method public static a(La0/n;Z)I
    .locals 0

    if-eqz p1, :cond_0

    iget-object p0, p0, La0/n;->k:Ljava/lang/Object;

    invoke-static {p0}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, La0/o;

    iget p0, p0, La0/o;->a:I

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    iget-object p0, p0, La0/n;->k:Ljava/lang/Object;

    invoke-static {p0}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, La0/o;

    iget p0, p0, La0/o;->a:I

    add-int/lit8 p0, p0, -0x1

    :goto_0
    return p0
.end method
