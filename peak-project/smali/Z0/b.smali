.class public final LZ0/b;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LZ0/d;

.field public N:I


# direct methods
.method public constructor <init>(LZ0/d;LD4/c;)V
    .locals 0

    iput-object p1, p0, LZ0/b;->M:LZ0/d;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, LZ0/b;->L:Ljava/lang/Object;

    iget p1, p0, LZ0/b;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LZ0/b;->N:I

    const-wide/16 v3, 0x0

    iget-object v0, p0, LZ0/b;->M:LZ0/d;

    const-wide/16 v1, 0x0

    move-object v5, p0

    invoke-virtual/range {v0 .. v5}, LZ0/d;->a(JJLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
