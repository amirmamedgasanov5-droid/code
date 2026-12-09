.class public final LV2/v0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Ljava/util/HashMap;

.field public M:Ljava/util/HashMap;

.field public N:Ljava/util/HashMap;

.field public O:Ljava/util/Iterator;

.field public P:Ljava/lang/String;

.field public Q:F

.field public R:F

.field public S:F

.field public T:Z

.field public U:I

.field public V:I

.field public synthetic W:Ljava/lang/Object;

.field public final synthetic X:LV2/y0;

.field public Y:I


# direct methods
.method public constructor <init>(LV2/y0;LD4/c;)V
    .locals 0

    iput-object p1, p0, LV2/v0;->X:LV2/y0;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iput-object p1, p0, LV2/v0;->W:Ljava/lang/Object;

    iget p1, p0, LV2/v0;->Y:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV2/v0;->Y:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v0, p0, LV2/v0;->X:LV2/y0;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v7, p0

    invoke-virtual/range {v0 .. v7}, LV2/y0;->c(Landroid/content/Context;Lx/y;FFFZLD4/c;)Ljava/io/Serializable;

    move-result-object p1

    return-object p1
.end method
