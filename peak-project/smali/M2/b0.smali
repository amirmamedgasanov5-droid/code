.class public final LM2/b0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:F

.field public M:F

.field public N:F

.field public O:F

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:LM2/c0;

.field public R:I


# direct methods
.method public constructor <init>(LM2/c0;LD4/c;)V
    .locals 0

    iput-object p1, p0, LM2/b0;->Q:LM2/c0;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LM2/b0;->P:Ljava/lang/Object;

    iget p1, p0, LM2/b0;->R:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LM2/b0;->R:I

    iget-object p1, p0, LM2/b0;->Q:LM2/c0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, LM2/c0;->a(FLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
