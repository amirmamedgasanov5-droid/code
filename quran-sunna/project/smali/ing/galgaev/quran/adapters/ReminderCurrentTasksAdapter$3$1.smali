.class Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;
.super Ljava/lang/Object;
.source "ReminderCurrentTasksAdapter.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;)V
    .locals 0

    .line 135
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 7

    .line 143
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 146
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$itemView:Landroid/view/View;

    new-array v1, v0, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v2, v1, v3

    iget-object v4, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;

    iget-object v4, v4, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$itemView:Landroid/view/View;

    .line 147
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x1

    aput v4, v1, v5

    const-string v4, "translationX"

    .line 146
    invoke-static {p1, v4, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 149
    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;

    iget-object v1, v1, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$itemView:Landroid/view/View;

    new-array v0, v0, [F

    iget-object v6, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;

    iget-object v6, v6, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$itemView:Landroid/view/View;

    .line 150
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    aput v6, v0, v3

    aput v2, v0, v5

    .line 149
    invoke-static {v1, v4, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 153
    new-instance v1, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1$1;-><init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;)V

    invoke-virtual {p1, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 177
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 178
    invoke-virtual {v1, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet$Builder;->before(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 179
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    :cond_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method
