.class Ling/galgaev/quran/dialog/DialogExtractProgress$2;
.super Ljava/lang/Object;
.source "DialogExtractProgress.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogExtractProgress;->onUnzipComplite()V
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

    .line 93
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress$2;->this$0:Ling/galgaev/quran/dialog/DialogExtractProgress;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogExtractProgress$2;->this$0:Ling/galgaev/quran/dialog/DialogExtractProgress;

    invoke-virtual {v0}, Ling/galgaev/quran/dialog/DialogExtractProgress;->dismissAllowingStateLoss()V

    return-void
.end method
