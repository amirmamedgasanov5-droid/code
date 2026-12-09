.class Ling/galgaev/quran/dialog/DialogChooseRange$1;
.super Ljava/lang/Object;
.source "DialogChooseRange.java"

# interfaces
.implements Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;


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

    .line 89
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$1;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChanged(Lio/apptik/widget/MultiSlider;Lio/apptik/widget/MultiSlider$Thumb;II)V
    .locals 0

    .line 95
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$1;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogChooseRange;->access$000(Ling/galgaev/quran/dialog/DialogChooseRange;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-nez p3, :cond_0

    .line 97
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$1;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogChooseRange;->etBegin:Landroid/widget/EditText;

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 99
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange$1;->this$0:Ling/galgaev/quran/dialog/DialogChooseRange;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogChooseRange;->etEnd:Landroid/widget/EditText;

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method
