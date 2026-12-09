.class public final Lq0/l;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Ljava/lang/CharSequence;

.field public M:Ljava/lang/Object;

.field public N:Lc5/d;

.field public O:J

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:Lq0/r;

.field public R:I


# direct methods
.method public constructor <init>(Lq0/r;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lq0/l;->Q:Lq0/r;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, Lq0/l;->P:Ljava/lang/Object;

    iget p1, p0, Lq0/l;->R:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lq0/l;->R:I

    iget-object v0, p0, Lq0/l;->Q:Lq0/r;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-object v5, p0

    invoke-static/range {v0 .. v5}, Lq0/r;->a(Lq0/r;Ljava/lang/CharSequence;JLandroid/view/textclassifier/TextClassifier;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
