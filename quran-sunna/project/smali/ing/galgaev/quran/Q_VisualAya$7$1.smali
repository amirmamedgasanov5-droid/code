.class Ling/galgaev/quran/Q_VisualAya$7$1;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Ling/galgaev/quran/intrface/DownloadSteps;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_VisualAya$7;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/Q_VisualAya$7;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya$7;)V
    .locals 0

    .line 1032
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$7$1;->this$1:Ling/galgaev/quran/Q_VisualAya$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .locals 2

    .line 1052
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$7$1;->this$1:Ling/galgaev/quran/Q_VisualAya$7;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$7;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya;->loading_panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1053
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$7$1;->this$1:Ling/galgaev/quran/Q_VisualAya$7;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$7;->this$0:Ling/galgaev/quran/Q_VisualAya;

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya;->showVaiToast(Ljava/lang/String;)V

    return-void
.end method

.method public onDowloadComplite(Ljava/lang/Integer;)V
    .locals 1

    .line 1035
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$7$1;->this$1:Ling/galgaev/quran/Q_VisualAya$7;

    iget-object p1, p1, Ling/galgaev/quran/Q_VisualAya$7;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object p1, p1, Ling/galgaev/quran/Q_VisualAya;->loading_panel:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1036
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$7$1;->this$1:Ling/galgaev/quran/Q_VisualAya$7;

    iget-object p1, p1, Ling/galgaev/quran/Q_VisualAya$7;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$7$1;->this$1:Ling/galgaev/quran/Q_VisualAya$7;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$7;->val$audioBackVer:Ljava/lang/String;

    invoke-static {p1, v0}, Ling/galgaev/quran/Q_VisualAya;->access$400(Ling/galgaev/quran/Q_VisualAya;Ljava/lang/String;)V

    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 2

    const/4 v0, 0x0

    .line 1041
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 1042
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$7$1;->this$1:Ling/galgaev/quran/Q_VisualAya$7;

    iget-object p1, p1, Ling/galgaev/quran/Q_VisualAya$7;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object p1, p1, Ling/galgaev/quran/Q_VisualAya;->myProgressBar:Landroid/widget/ProgressBar;

    long-to-int v1, v0

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 1047
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$7$1;->this$1:Ling/galgaev/quran/Q_VisualAya$7;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$7;->this$0:Ling/galgaev/quran/Q_VisualAya;

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0410\u0443\u0434\u0438\u043e\u0440\u044f\u0434"

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya;->loadingPanelInit(Ljava/lang/String;)V

    return-void
.end method
