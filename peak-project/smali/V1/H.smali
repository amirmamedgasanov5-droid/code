.class public final LV1/H;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:LV1/G;


# direct methods
.method public constructor <init>(ILandroid/view/animation/Interpolator;J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    new-instance v0, LV1/F;

    invoke-static {p1, p2, p3, p4}, LL2/h;->j(ILandroid/view/animation/Interpolator;J)Landroid/view/WindowInsetsAnimation;

    move-result-object p1

    invoke-direct {v0, p1}, LV1/F;-><init>(Landroid/view/WindowInsetsAnimation;)V

    iput-object v0, p0, LV1/H;->a:LV1/G;

    goto :goto_0

    :cond_0
    new-instance v0, LV1/D;

    invoke-direct {v0, p1, p2, p3, p4}, LV1/G;-><init>(ILandroid/view/animation/Interpolator;J)V

    iput-object v0, p0, LV1/H;->a:LV1/G;

    :goto_0
    return-void
.end method
