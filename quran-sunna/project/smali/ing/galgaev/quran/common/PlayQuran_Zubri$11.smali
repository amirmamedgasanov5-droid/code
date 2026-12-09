.class Ling/galgaev/quran/common/PlayQuran_Zubri$11;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->loadingPanelInit(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/String;)V
    .locals 0

    .line 1389
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1392
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->loading_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1393
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const v2, 0x7f09019e

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->loading_panel:Landroid/widget/LinearLayout;

    .line 1394
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const v2, 0x7f09021e

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->myProgressBar:Landroid/widget/ProgressBar;

    .line 1395
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const v2, 0x7f090391

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->tvStatus:Landroid/widget/TextView;

    .line 1397
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->loading_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1398
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->tvStatus:Landroid/widget/TextView;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1399
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->myProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
