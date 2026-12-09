.class public final Lv1/d;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Ljava/util/List;

.field public M:Lv1/F;

.field public N:I

.field public O:I

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:Lv1/g;

.field public R:I


# direct methods
.method public constructor <init>(Lv1/g;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lv1/d;->Q:Lv1/g;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lv1/d;->P:Ljava/lang/Object;

    iget p1, p0, Lv1/d;->R:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lv1/d;->R:I

    iget-object p1, p0, Lv1/d;->Q:Lv1/g;

    invoke-virtual {p1, p0}, Lv1/g;->b(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
