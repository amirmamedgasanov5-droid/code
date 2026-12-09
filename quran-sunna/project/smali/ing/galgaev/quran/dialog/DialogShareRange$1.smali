.class Ling/galgaev/quran/dialog/DialogShareRange$1;
.super Ljava/lang/Object;
.source "DialogShareRange.java"

# interfaces
.implements Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogShareRange;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogShareRange;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogShareRange;)V
    .locals 0

    .line 48
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogShareRange$1;->this$0:Ling/galgaev/quran/dialog/DialogShareRange;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChanged(Lio/apptik/widget/MultiSlider;Lio/apptik/widget/MultiSlider$Thumb;II)V
    .locals 0

    if-nez p3, :cond_0

    .line 55
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "val 1 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 57
    :cond_0
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "val 2 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
