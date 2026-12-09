.class public final synthetic LV2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lkotlin/jvm/internal/r;

.field public final synthetic K:LU4/w;

.field public final synthetic L:LR/c;

.field public final synthetic M:LK4/a;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/r;LU4/w;LR/c;LK4/a;I)V
    .locals 0

    iput p5, p0, LV2/d;->I:I

    iput-object p1, p0, LV2/d;->J:Lkotlin/jvm/internal/r;

    iput-object p2, p0, LV2/d;->K:LU4/w;

    iput-object p3, p0, LV2/d;->L:LR/c;

    iput-object p4, p0, LV2/d;->M:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 9

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, LV2/d;->K:LU4/w;

    const/4 v2, 0x3

    const/4 v3, 0x0

    iget-object v4, p0, LV2/d;->M:LK4/a;

    iget-object v5, p0, LV2/d;->L:LR/c;

    const/high16 v6, 0x42f00000    # 120.0f

    iget-object v7, p0, LV2/d;->J:Lkotlin/jvm/internal/r;

    iget v8, p0, LV2/d;->I:I

    packed-switch v8, :pswitch_data_0

    iget v7, v7, Lkotlin/jvm/internal/r;->I:F

    cmpl-float v6, v7, v6

    if-lez v6, :cond_0

    sget-object v6, LV2/O;->b:Ljava/util/List;

    new-instance v6, LV2/N;

    invoke-direct {v6, v5, v4, v3}, LV2/N;-><init>(LR/c;LK4/a;LB4/d;)V

    invoke-static {v1, v3, v3, v6, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_0
    return-object v0

    :pswitch_0
    iget v7, v7, Lkotlin/jvm/internal/r;->I:F

    cmpl-float v6, v7, v6

    if-lez v6, :cond_1

    sget v6, LV2/y;->b:I

    new-instance v6, LV2/v;

    invoke-direct {v6, v5, v4, v3}, LV2/v;-><init>(LR/c;LK4/a;LB4/d;)V

    invoke-static {v1, v3, v3, v6, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_1
    return-object v0

    :pswitch_1
    iget v7, v7, Lkotlin/jvm/internal/r;->I:F

    cmpl-float v6, v7, v6

    if-lez v6, :cond_2

    sget-object v6, LV2/g;->b:Ljava/util/List;

    new-instance v6, LV2/f;

    invoke-direct {v6, v5, v4, v3}, LV2/f;-><init>(LR/c;LK4/a;LB4/d;)V

    invoke-static {v1, v3, v3, v6, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_2
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
