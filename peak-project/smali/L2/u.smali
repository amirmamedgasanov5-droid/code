.class public final synthetic LL2/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:LK4/c;

.field public final synthetic J:Z

.field public final synthetic K:I

.field public final synthetic L:Lv0/c0;


# direct methods
.method public synthetic constructor <init>(LK4/c;ZILv0/c0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/u;->I:LK4/c;

    iput-boolean p2, p0, LL2/u;->J:Z

    iput p3, p0, LL2/u;->K:I

    iput-object p4, p0, LL2/u;->L:Lv0/c0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Lr1/J;

    const-string v0, "r"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/u;->I:LK4/c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-boolean v0, p0, LL2/u;->J:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, LL2/u;->L:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const v2, 0x3f1eb852    # 0.62f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    iget-wide v1, p1, Lr1/J;->c:J

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    int-to-float v1, v1

    iget-object v2, p1, Lr1/J;->b:Lr1/o;

    iget v2, v2, Lr1/o;->d:F

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    iget v2, p0, LL2/u;->K:I

    if-ne v2, v1, :cond_2

    invoke-virtual {p1}, Lr1/J;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    :goto_0
    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result p1

    const v1, 0x3d8f5c29    # 0.07f

    sub-float/2addr p1, v1

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
