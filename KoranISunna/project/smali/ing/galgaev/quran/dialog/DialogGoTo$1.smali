.class Ling/galgaev/quran/dialog/DialogGoTo$1;
.super Ljava/lang/Object;
.source "DialogGoTo.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 179
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo$1;->this$0:Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 182
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo$1;->this$0:Ling/galgaev/quran/dialog/DialogGoTo;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogGoTo;->scroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method
