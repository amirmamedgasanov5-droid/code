.class public final LT/o;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:J

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LT/r;

.field public O:I


# direct methods
.method public constructor <init>(LT/r;LD4/c;)V
    .locals 0

    iput-object p1, p0, LT/o;->N:LT/r;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iput-object p1, p0, LT/o;->M:Ljava/lang/Object;

    iget p1, p0, LT/o;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LT/o;->O:I

    const/4 p1, 0x0

    iget-object v0, p0, LT/o;->N:LT/r;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2, p1, p0}, LT/r;->b(JLV/V0;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
