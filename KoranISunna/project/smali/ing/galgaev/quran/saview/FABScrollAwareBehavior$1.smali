.class Ling/galgaev/quran/saview/FABScrollAwareBehavior$1;
.super Ljava/lang/Object;
.source "FABScrollAwareBehavior.java"

# interfaces
.implements Landroidx/core/view/ViewPropertyAnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/saview/FABScrollAwareBehavior;->animateOut(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/saview/FABScrollAwareBehavior;


# direct methods
.method constructor <init>(Ling/galgaev/quran/saview/FABScrollAwareBehavior;)V
    .locals 0

    .line 49
    iput-object p1, p0, Ling/galgaev/quran/saview/FABScrollAwareBehavior$1;->this$0:Ling/galgaev/quran/saview/FABScrollAwareBehavior;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/view/View;)V
    .locals 1

    .line 55
    iget-object p1, p0, Ling/galgaev/quran/saview/FABScrollAwareBehavior$1;->this$0:Ling/galgaev/quran/saview/FABScrollAwareBehavior;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ling/galgaev/quran/saview/FABScrollAwareBehavior;->access$002(Ling/galgaev/quran/saview/FABScrollAwareBehavior;Z)Z

    return-void
.end method

.method public onAnimationEnd(Landroid/view/View;)V
    .locals 2

    .line 59
    iget-object v0, p0, Ling/galgaev/quran/saview/FABScrollAwareBehavior$1;->this$0:Ling/galgaev/quran/saview/FABScrollAwareBehavior;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ling/galgaev/quran/saview/FABScrollAwareBehavior;->access$002(Ling/galgaev/quran/saview/FABScrollAwareBehavior;Z)Z

    const/16 v0, 0x8

    .line 60
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onAnimationStart(Landroid/view/View;)V
    .locals 1

    .line 51
    iget-object p1, p0, Ling/galgaev/quran/saview/FABScrollAwareBehavior$1;->this$0:Ling/galgaev/quran/saview/FABScrollAwareBehavior;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ling/galgaev/quran/saview/FABScrollAwareBehavior;->access$002(Ling/galgaev/quran/saview/FABScrollAwareBehavior;Z)Z

    return-void
.end method
