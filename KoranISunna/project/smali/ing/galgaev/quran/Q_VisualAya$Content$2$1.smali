.class Ling/galgaev/quran/Q_VisualAya$Content$2$1;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_VisualAya$Content$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/Q_VisualAya$Content$2;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya$Content$2;)V
    .locals 0

    .line 2609
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2$1;->this$1:Ling/galgaev/quran/Q_VisualAya$Content$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2612
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$2$1;->this$1:Ling/galgaev/quran/Q_VisualAya$Content$2;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2613
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2$1;->this$1:Ling/galgaev/quran/Q_VisualAya$Content$2;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content$2;->access$2000(Ling/galgaev/quran/Q_VisualAya$Content$2;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2615
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$2$1;->this$1:Ling/galgaev/quran/Q_VisualAya$Content$2;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2616
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2$1;->this$1:Ling/galgaev/quran/Q_VisualAya$Content$2;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content$2;->access$2000(Ling/galgaev/quran/Q_VisualAya$Content$2;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
