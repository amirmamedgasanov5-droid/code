.class public final Ln1/c;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Ljava/lang/Object;

.field public M:LD1/k;

.field public N:I

.field public O:I

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:Ln1/f;

.field public R:I


# direct methods
.method public constructor <init>(Ln1/f;LD4/c;)V
    .locals 0

    iput-object p1, p0, Ln1/c;->Q:Ln1/f;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ln1/c;->P:Ljava/lang/Object;

    iget p1, p0, Ln1/c;->R:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ln1/c;->R:I

    iget-object p1, p0, Ln1/c;->Q:Ln1/f;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p0}, Ln1/f;->a(Ln1/f;Landroid/view/ScrollCaptureSession;LD1/k;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
