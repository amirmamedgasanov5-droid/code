.class public final LS2/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LE0/e;

.field public b:F

.field public c:F

.field public final d:I

.field public e:I

.field public f:Z

.field public g:F

.field public h:F

.field public i:F

.field public j:F

.field public k:F

.field public l:I

.field public m:I

.field public n:F

.field public o:Z

.field public final p:Ljava/util/ArrayList;

.field public final q:Ljava/util/ArrayList;

.field public final r:Ljava/util/ArrayList;

.field public s:F

.field public t:F

.field public u:F

.field public v:F

.field public final w:F

.field public final x:F


# direct methods
.method public constructor <init>(LS2/p;LE0/e;)V
    .locals 4

    const-string v0, "meta"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LS2/b;->a:LE0/e;

    const/high16 p2, 0x42700000    # 60.0f

    iput p2, p0, LS2/b;->b:F

    iput p2, p0, LS2/b;->c:F

    iget p2, p1, LS2/p;->c:I

    const/4 v0, 0x3

    add-int/2addr p2, v0

    iput p2, p0, LS2/b;->d:I

    iput p2, p0, LS2/b;->e:I

    iget p2, p1, LS2/p;->e:I

    const/4 v1, 0x0

    if-lez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    move p2, v1

    :goto_0
    iput-boolean p2, p0, LS2/b;->f:Z

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, LS2/b;->k:F

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, LS2/b;->p:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, LS2/b;->q:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, LS2/b;->r:Ljava/util/ArrayList;

    const v2, 0x3f4ccccd    # 0.8f

    iput v2, p0, LS2/b;->s:F

    const/high16 v2, 0x40e00000    # 7.0f

    iput v2, p0, LS2/b;->t:F

    const/high16 v2, 0x41f00000    # 30.0f

    iput v2, p0, LS2/b;->u:F

    const/high16 v2, 0x40200000    # 2.5f

    iput v2, p0, LS2/b;->v:F

    const/4 v2, 0x4

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    iget v3, p1, LS2/p;->d:I

    invoke-static {v3, v1, v0}, LO3/y3;->e(III)I

    move-result v0

    aget v0, v2, v0

    iput v0, p0, LS2/b;->w:F

    iget p1, p1, LS2/p;->f:I

    int-to-float p1, p1

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p1, v0

    add-float/2addr p1, p2

    iput p1, p0, LS2/b;->x:F

    return-void

    :array_0
    .array-data 4
        0x0
        0x41b00000    # 22.0f
        0x42100000    # 36.0f
        0x42500000    # 52.0f
    .end array-data
.end method


# virtual methods
.method public final a(FFJLjava/lang/String;)V
    .locals 8

    iget-object v0, p0, LS2/b;->r:Ljava/util/ArrayList;

    new-instance v7, LS2/s;

    move-object v1, v7

    move v2, p1

    move v3, p2

    move-wide v4, p3

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, LS2/s;-><init>(FFJLjava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
