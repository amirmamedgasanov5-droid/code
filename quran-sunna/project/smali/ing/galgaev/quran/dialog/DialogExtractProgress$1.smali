.class Ling/galgaev/quran/dialog/DialogExtractProgress$1;
.super Ljava/lang/Object;
.source "DialogExtractProgress.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogExtractProgress;->startUnzip()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogExtractProgress;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogExtractProgress;)V
    .locals 0

    .line 60
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress$1;->this$0:Ling/galgaev/quran/dialog/DialogExtractProgress;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u041f\u0415\u0420\u0412\u041e\u041d\u0410\u0427\u0410\u041b\u042c\u041d\u041e\u0415 \u041a\u041e\u041f\u0418\u0420\u041e\u0412\u0410\u041d\u0418\u0415 \u0411\u0410\u0417 \u0418\u0417 \u0410\u0421\u0421\u0415\u0422"

    .line 63
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    new-instance v0, Ling/galgaev/quran/database/DB_Local_Timings;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress$1;->this$0:Ling/galgaev/quran/dialog/DialogExtractProgress;

    invoke-virtual {v1}, Ling/galgaev/quran/dialog/DialogExtractProgress;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Ling/galgaev/quran/database/DB_Local_Timings;-><init>(Landroid/content/Context;)V

    .line 65
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress$1;->this$0:Ling/galgaev/quran/dialog/DialogExtractProgress;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/database/DB_Local_Timings;->checkAndOpen(Ling/galgaev/quran/intrface/UnzipSteps;)V

    return-void
.end method
