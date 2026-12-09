.class public final Lx/M;
.super Lx/v;
.source "SourceFile"


# instance fields
.field public final L:Ljava/lang/Object;

.field public final M:Lx/A;

.field public final N:I

.field public final O:I


# direct methods
.method public constructor <init>(Lx/B;Landroid/util/Size;Lx/A;)V
    .locals 0

    invoke-direct {p0, p1}, Lx/v;-><init>(Lx/B;)V

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx/M;->L:Ljava/lang/Object;

    if-nez p2, :cond_0

    iget-object p1, p0, Lx/v;->J:Lx/B;

    invoke-interface {p1}, Lx/B;->a()I

    move-result p1

    iput p1, p0, Lx/M;->N:I

    iget-object p1, p0, Lx/v;->J:Lx/B;

    invoke-interface {p1}, Lx/B;->b()I

    move-result p1

    iput p1, p0, Lx/M;->O:I

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p1

    iput p1, p0, Lx/M;->N:I

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p1

    iput p1, p0, Lx/M;->O:I

    :goto_0
    iput-object p3, p0, Lx/M;->M:Lx/A;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Lx/M;->N:I

    return v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Lx/M;->O:I

    return v0
.end method

.method public final j()Lx/A;
    .locals 1

    iget-object v0, p0, Lx/M;->M:Lx/A;

    return-object v0
.end method
