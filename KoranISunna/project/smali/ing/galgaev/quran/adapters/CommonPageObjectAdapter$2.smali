.class Ling/galgaev/quran/adapters/CommonPageObjectAdapter$2;
.super Ljava/lang/Object;
.source "CommonPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->zagaolovok(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/CommonPageObjectAdapter;)V
    .locals 0

    .line 332
    iput-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 336
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041d\u043e\u043c\u0435\u0440 \u0417\u0430\u0433\u043e\u043b\u043e\u0432\u043a\u0430 -  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 340
    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/CommonPageObjectAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/ShowInZagolovokCommon;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerGlavi"

    .line 341
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 343
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/CommonPageObjectAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
