.class public final LV/G0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:J

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LV/H0;

.field public O:I


# direct methods
.method public constructor <init>(LV/H0;LD4/c;)V
    .locals 0

    iput-object p1, p0, LV/G0;->N:LV/H0;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, LV/G0;->M:Ljava/lang/Object;

    iget p1, p0, LV/G0;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/G0;->O:I

    const-wide/16 v3, 0x0

    iget-object v0, p0, LV/G0;->N:LV/H0;

    const-wide/16 v1, 0x0

    move-object v5, p0

    invoke-virtual/range {v0 .. v5}, LV/H0;->H(JJLB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
