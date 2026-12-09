.class Ling/galgaev/quran/dialog/DialogSelectAudioTranslate$1;
.super Ljava/lang/Object;
.source "DialogSelectAudioTranslate.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;)V
    .locals 0

    .line 111
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate$1;->this$0:Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-string p1, "myLogs"

    const-string p2, "prefBackSimple setOnItemSelectedListener "

    .line 113
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate$1;->this$0:Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;

    iget-object p2, p1, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->valuesLV:[Ljava/lang/String;

    aget-object p2, p2, p3

    invoke-virtual {p1, p2}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setOneMushaf(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
