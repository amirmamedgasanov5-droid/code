.class Ling/galgaev/quran/dialog/DialogGoTo$2;
.super Ljava/lang/Object;
.source "DialogGoTo.java"

# interfaces
.implements Landroid/widget/NumberPicker$OnValueChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogGoTo;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogGoTo;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogGoTo;)V
    .locals 0

    .line 231
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo$2;->this$0:Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChange(Landroid/widget/NumberPicker;II)V
    .locals 0

    .line 239
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo$2;->this$0:Ling/galgaev/quran/dialog/DialogGoTo;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogGoTo;->tvTextSuraName:Landroid/widget/TextSwitcher;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogGoTo$2;->this$0:Ling/galgaev/quran/dialog/DialogGoTo;

    add-int/lit8 p3, p3, -0x1

    invoke-static {p2, p3}, Ling/galgaev/quran/dialog/DialogGoTo;->access$000(Ling/galgaev/quran/dialog/DialogGoTo;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo$2;->this$0:Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-static {p1, p3}, Ling/galgaev/quran/dialog/DialogGoTo;->access$100(Ling/galgaev/quran/dialog/DialogGoTo;I)V

    return-void
.end method
