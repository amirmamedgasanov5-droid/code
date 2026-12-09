.class Ling/galgaev/quran/service/BonusPlayerHelper$3;
.super Ljava/lang/Object;
.source "BonusPlayerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/BonusPlayerHelper;->showToast(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/BonusPlayerHelper;Ljava/lang/String;)V
    .locals 0

    .line 262
    iput-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$3;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    iput-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper$3;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 265
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper$3;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-static {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$000(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$3;->val$message:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
