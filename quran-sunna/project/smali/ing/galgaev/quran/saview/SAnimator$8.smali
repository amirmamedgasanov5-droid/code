.class Ling/galgaev/quran/saview/SAnimator$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/saview/SAnimator;->caligraphyDemo()V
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

    .line 203
    iput-object p1, p0, Ling/galgaev/quran/saview/SAnimator$8;->this$0:Ling/galgaev/quran/saview/SAnimator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 207
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    const/16 v0, 0x45

    .line 208
    invoke-virtual {p1, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Anamtion - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator$8;->this$0:Ling/galgaev/quran/saview/SAnimator;

    iget-object v1, v1, Ling/galgaev/quran/saview/SAnimator;->caligAr:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator$8;->this$0:Ling/galgaev/quran/saview/SAnimator;

    iget-object v0, v0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator$8;->this$0:Ling/galgaev/quran/saview/SAnimator;

    iget-object v1, v1, Ling/galgaev/quran/saview/SAnimator;->caligAr:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object p1, p0, Ling/galgaev/quran/saview/SAnimator$8;->this$0:Ling/galgaev/quran/saview/SAnimator;

    iget-object p1, p1, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method
