.class public final LZ0/f;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:J

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LZ0/g;

.field public O:I


# direct methods
.method public constructor <init>(LZ0/g;LD4/c;)V
    .locals 0

    iput-object p1, p0, LZ0/f;->N:LZ0/g;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, LZ0/f;->M:Ljava/lang/Object;

    iget p1, p0, LZ0/f;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LZ0/f;->O:I

    iget-object p1, p0, LZ0/f;->N:LZ0/g;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1, p0}, LZ0/g;->T(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
