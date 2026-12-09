.class public final LV/l0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LV/X0;

.field public M:Lkotlin/jvm/internal/r;

.field public N:F

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:LV/u0;

.field public Q:I


# direct methods
.method public constructor <init>(LV/u0;LD4/c;)V
    .locals 0

    iput-object p1, p0, LV/l0;->P:LV/u0;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, LV/l0;->O:Ljava/lang/Object;

    iget p1, p0, LV/l0;->Q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/l0;->Q:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v0, p0, LV/l0;->P:LV/u0;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p0

    invoke-static/range {v0 .. v5}, LV/u0;->a(LV/u0;LV/X0;LV/i0;FFLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
