.class public final Lr4/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr4/h;
.implements LD1/c;


# instance fields
.field public I:F

.field public J:F

.field public K:J

.field public L:LD1/m;

.field public M:F

.field public N:Landroid/graphics/RenderEffect;

.field public final O:Lr/l;

.field public final synthetic P:Lr4/f;


# direct methods
.method public constructor <init>(Lr4/f;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr4/e;->P:Lr4/f;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lr4/e;->I:F

    iput p1, p0, Lr4/e;->J:F

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v0, p0, Lr4/e;->K:J

    sget-object p1, LD1/m;->I:LD1/m;

    iput-object p1, p0, Lr4/e;->L:LD1/m;

    new-instance p1, Lr/l;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Lr/l;-><init>(I)V

    iput-object p1, p0, Lr4/e;->O:Lr/l;

    return-void
.end method


# virtual methods
.method public final L()F
    .locals 1

    iget v0, p0, Lr4/e;->J:F

    return v0
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/RuntimeShader;
    .locals 1

    iget-object v0, p0, Lr4/e;->O:Lr/l;

    invoke-virtual {v0, p1, p2}, Lr/l;->c(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/RuntimeShader;

    move-result-object p1

    return-object p1
.end method

.method public final j()F
    .locals 1

    iget v0, p0, Lr4/e;->I:F

    return v0
.end method
