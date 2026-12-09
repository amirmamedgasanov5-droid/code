.class Ling/galgaev/quran/dialog/DialogChooseRange$3;
.super Ljava/lang/Object;
.source "DialogChooseRange.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogChooseRange;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogChooseRange;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogChooseRange;)V
    .locals 0

    .line 124
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$3;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 135
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogChooseRange$3;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    const/4 p3, 0x0

    invoke-static {p2, p3}, Ling/galgaev/quran/dialog/DialogChooseRange;->access$002(Ling/galgaev/quran/dialog/DialogChooseRange;Z)Z

    .line 136
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-eqz p2, :cond_0

    .line 137
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogChooseRange$3;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogChooseRange;->access$100(Ling/galgaev/quran/dialog/DialogChooseRange;)Lio/apptik/widget/MultiSlider;

    move-result-object p2

    invoke-virtual {p2, p3}, Lio/apptik/widget/MultiSlider;->getThumb(I)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 139
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$3;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Ling/galgaev/quran/dialog/DialogChooseRange;->access$002(Ling/galgaev/quran/dialog/DialogChooseRange;Z)Z

    return-void
.end method
