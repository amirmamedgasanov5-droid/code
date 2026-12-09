.class public final LX2/Y;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:F

.field public final b:LK4/c;

.field public c:I

.field public d:Z

.field public e:F

.field public f:F

.field public g:F

.field public h:J

.field public i:F

.field public j:F

.field public k:F

.field public l:F

.field public m:F

.field public final n:Ly4/j;

.field public o:Z

.field public p:F

.field public q:F

.field public r:F

.field public s:F

.field public final t:Ljava/util/ArrayList;

.field public final u:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljava/lang/Float;FLK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, LX2/Y;->a:F

    iput-object p3, p0, LX2/Y;->b:LK4/c;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, LX2/Y;->g:F

    new-instance p1, Ly4/j;

    invoke-direct {p1}, Ly4/j;-><init>()V

    iput-object p1, p0, LX2/Y;->n:Ly4/j;

    const/4 p1, 0x1

    iput-boolean p1, p0, LX2/Y;->o:Z

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, LX2/Y;->q:F

    iput p1, p0, LX2/Y;->r:F

    const/high16 p1, -0x3d3a0000    # -99.0f

    iput p1, p0, LX2/Y;->s:F

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LX2/Y;->t:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LX2/Y;->u:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(JF)I
    .locals 0

    long-to-float p1, p1

    const p2, 0x4e6e6b28    # 1.0E9f

    div-float/2addr p1, p2

    sub-float/2addr p1, p3

    :goto_0
    iget-object p2, p0, LX2/Y;->u:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->floatValue()F

    move-result p3

    cmpl-float p3, p3, p1

    if-ltz p3, :cond_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, LX2/Y;->c:I

    return p1
.end method
