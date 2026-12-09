.class Ling/galgaev/quran/saview/SAnimator$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/saview/SAnimator;->stopSuraAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/saview/SAnimator;


# direct methods
.method constructor <init>(Ling/galgaev/quran/saview/SAnimator;)V
    .locals 0

    .line 123
    iput-object p1, p0, Ling/galgaev/quran/saview/SAnimator$3;->this$0:Ling/galgaev/quran/saview/SAnimator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 126
    iget-object p1, p0, Ling/galgaev/quran/saview/SAnimator$3;->this$0:Ling/galgaev/quran/saview/SAnimator;

    iget-object p1, p1, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method
