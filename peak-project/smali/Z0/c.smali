.class public final LZ0/c;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LZ0/d;

.field public N:I


# direct methods
.method public constructor <init>(LZ0/d;LD4/c;)V
    .locals 0

    iput-object p1, p0, LZ0/c;->M:LZ0/d;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, LZ0/c;->L:Ljava/lang/Object;

    iget p1, p0, LZ0/c;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LZ0/c;->N:I

    iget-object p1, p0, LZ0/c;->M:LZ0/d;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1, p0}, LZ0/d;->b(JLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
