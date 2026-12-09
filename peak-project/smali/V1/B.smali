.class public final LV1/B;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic a:LV1/H;

.field public final synthetic b:Landroid/view/View;


# direct methods
.method public constructor <init>(LV1/H;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, LV1/B;->a:LV1/H;

    iput-object p2, p0, LV1/B;->b:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    iget-object p1, p0, LV1/B;->a:LV1/H;

    iget-object v0, p1, LV1/H;->a:LV1/G;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, LV1/G;->d(F)V

    iget-object v0, p0, LV1/B;->b:Landroid/view/View;

    invoke-static {p1, v0}, LV1/D;->e(LV1/H;Landroid/view/View;)V

    return-void
.end method
