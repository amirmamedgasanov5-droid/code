.class public final LV2/u0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Landroid/content/Context;

.field public M:Lx/y;

.field public N:Ljava/util/ArrayList;

.field public O:F

.field public P:F

.field public Q:F

.field public R:I

.field public S:I

.field public synthetic T:Ljava/lang/Object;

.field public final synthetic U:LV2/y0;

.field public V:I


# direct methods
.method public constructor <init>(LV2/y0;LD4/c;)V
    .locals 0

    iput-object p1, p0, LV2/u0;->U:LV2/y0;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iput-object p1, p0, LV2/u0;->T:Ljava/lang/Object;

    iget p1, p0, LV2/u0;->V:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV2/u0;->V:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v0, p0, LV2/u0;->U:LV2/y0;

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p0

    invoke-virtual/range {v0 .. v6}, LV2/y0;->a(Landroid/content/Context;Lx/y;FFFLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
