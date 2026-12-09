.class Ling/galgaev/quran/dialog/DialogChooseRange$4;
.super Ljava/lang/Object;
.source "DialogChooseRange.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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

    .line 145
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$4;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 149
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$4;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogChooseRange;->access$100(Ling/galgaev/quran/dialog/DialogChooseRange;)Lio/apptik/widget/MultiSlider;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lio/apptik/widget/MultiSlider;->getThumb(I)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogChooseRange$4;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogChooseRange;->etEnd:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 150
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$4;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogChooseRange;->access$200(Ling/galgaev/quran/dialog/DialogChooseRange;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
