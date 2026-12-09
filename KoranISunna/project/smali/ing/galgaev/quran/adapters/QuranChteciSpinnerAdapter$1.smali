.class Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$1;
.super Ljava/lang/Object;
.source "QuranChteciSpinnerAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)V
    .locals 0

    .line 126
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 130
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 135
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->access$300(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 136
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    iget-object v1, v1, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 138
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    .line 139
    new-instance v0, Landroid/view/KeyEvent;

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 140
    new-instance v0, Landroid/view/KeyEvent;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    return-void
.end method
