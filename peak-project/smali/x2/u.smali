.class public final Lx2/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public final I:Lx2/w;

.field public final J:Landroid/os/Bundle;

.field public final K:Z

.field public final L:I

.field public final M:Z


# direct methods
.method public constructor <init>(Lx2/w;Landroid/os/Bundle;ZIZ)V
    .locals 1

    const-string v0, "destination"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx2/u;->I:Lx2/w;

    iput-object p2, p0, Lx2/u;->J:Landroid/os/Bundle;

    iput-boolean p3, p0, Lx2/u;->K:Z

    iput p4, p0, Lx2/u;->L:I

    iput-boolean p5, p0, Lx2/u;->M:Z

    return-void
.end method


# virtual methods
.method public final a(Lx2/u;)I
    .locals 4

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    iget-boolean v1, p1, Lx2/u;->K:Z

    iget-boolean v2, p0, Lx2/u;->K:Z

    if-eqz v2, :cond_0

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v3, -0x1

    if-nez v2, :cond_1

    if-eqz v1, :cond_1

    return v3

    :cond_1
    iget v1, p0, Lx2/u;->L:I

    iget v2, p1, Lx2/u;->L:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_2

    return v0

    :cond_2
    if-gez v1, :cond_3

    return v3

    :cond_3
    iget-object v1, p1, Lx2/u;->J:Landroid/os/Bundle;

    iget-object v2, p0, Lx2/u;->J:Landroid/os/Bundle;

    if-eqz v2, :cond_4

    if-nez v1, :cond_4

    return v0

    :cond_4
    if-nez v2, :cond_5

    if-eqz v1, :cond_5

    return v3

    :cond_5
    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/os/BaseBundle;->size()I

    move-result v2

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/os/BaseBundle;->size()I

    move-result v1

    sub-int/2addr v2, v1

    if-lez v2, :cond_6

    return v0

    :cond_6
    if-gez v2, :cond_7

    return v3

    :cond_7
    iget-boolean p1, p1, Lx2/u;->M:Z

    iget-boolean v1, p0, Lx2/u;->M:Z

    if-eqz v1, :cond_8

    if-nez p1, :cond_8

    return v0

    :cond_8
    if-nez v1, :cond_9

    if-eqz p1, :cond_9

    return v3

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lx2/u;

    invoke-virtual {p0, p1}, Lx2/u;->a(Lx2/u;)I

    move-result p1

    return p1
.end method
