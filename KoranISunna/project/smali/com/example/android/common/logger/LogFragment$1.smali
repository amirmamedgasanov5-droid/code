.class Lcom/example/android/common/logger/LogFragment$1;
.super Ljava/lang/Object;
.source "LogFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/android/common/logger/LogFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/android/common/logger/LogFragment;


# direct methods
.method constructor <init>(Lcom/example/android/common/logger/LogFragment;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/example/android/common/logger/LogFragment$1;->this$0:Lcom/example/android/common/logger/LogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 101
    iget-object p1, p0, Lcom/example/android/common/logger/LogFragment$1;->this$0:Lcom/example/android/common/logger/LogFragment;

    invoke-static {p1}, Lcom/example/android/common/logger/LogFragment;->access$000(Lcom/example/android/common/logger/LogFragment;)Landroid/widget/ScrollView;

    move-result-object p1

    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
