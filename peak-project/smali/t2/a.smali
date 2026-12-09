.class public abstract Lt2/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lr4/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lr4/b;-><init>(I)V

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Lt2/a;->a:Lv0/B;

    return-void
.end method

.method public static a(Lv0/r;)Landroidx/lifecycle/d0;
    .locals 3

    sget-object v0, Lt2/a;->a:Lv0/B;

    invoke-virtual {p0, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/d0;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const v0, 0x4b1d16e9    # 1.0295017E7f

    invoke-virtual {p0, v0}, Lv0/r;->Z(I)V

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {p0, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Landroidx/lifecycle/Q;->f(Landroid/view/View;)Landroidx/lifecycle/d0;

    move-result-object v0

    :goto_0
    invoke-virtual {p0, v1}, Lv0/r;->p(Z)V

    goto :goto_1

    :cond_0
    const v2, 0x4b1d128d    # 1.0293901E7f

    invoke-virtual {p0, v2}, Lv0/r;->Z(I)V

    goto :goto_0

    :goto_1
    return-object v0
.end method
