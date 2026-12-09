.class public final Lh1/z;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LO/z;

.field public M:LW4/b;

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lh1/B;

.field public P:I


# direct methods
.method public constructor <init>(Lh1/B;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lh1/z;->O:Lh1/B;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lh1/z;->N:Ljava/lang/Object;

    iget p1, p0, Lh1/z;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lh1/z;->P:I

    iget-object p1, p0, Lh1/z;->O:Lh1/B;

    invoke-virtual {p1, p0}, Lh1/B;->g(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
