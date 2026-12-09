.class public final Ln1/i;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ln1/j;

.field public N:I


# direct methods
.method public constructor <init>(Ln1/j;LD4/c;)V
    .locals 0

    iput-object p1, p0, Ln1/i;->M:Ln1/j;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ln1/i;->L:Ljava/lang/Object;

    iget p1, p0, Ln1/i;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ln1/i;->N:I

    iget-object p1, p0, Ln1/i;->M:Ln1/j;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ln1/j;->b(FLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
