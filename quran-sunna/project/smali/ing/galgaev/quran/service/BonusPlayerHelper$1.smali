.class Ling/galgaev/quran/service/BonusPlayerHelper$1;
.super Ljava/lang/Object;
.source "BonusPlayerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/BonusPlayerHelper;->onDowloadComplite(Ljava/lang/Integer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

.field final synthetic val$htmlCode:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/BonusPlayerHelper;Ljava/lang/Integer;)V
    .locals 0

    .line 118
    iput-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$1;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    iput-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper$1;->val$htmlCode:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 121
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper$1;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-static {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$000(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerHelper$1;->val$htmlCode:Ljava/lang/Integer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
