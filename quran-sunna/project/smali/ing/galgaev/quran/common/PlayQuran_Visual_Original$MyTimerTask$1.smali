.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

.field final synthetic val$codeHTML:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;I)V
    .locals 0

    .line 901
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->val$codeHTML:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 906
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->val$codeHTML:I

    const/16 v1, 0xc8

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->val$codeHTML:I

    const/16 v5, 0xce

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    or-int/2addr v0, v4

    if-eqz v0, :cond_2

    .line 908
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1400(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    .line 909
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1200(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    goto :goto_4

    .line 911
    :cond_2
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->val$codeHTML:I

    const/16 v4, 0x194

    if-ne v0, v4, :cond_3

    .line 913
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u0422\u0430\u043a\u043e\u0433\u043e \u0424\u0430\u0439\u043b\u0430(\u0434\u0430\u043d\u043d\u043e\u0433\u043e \u0447\u0442\u0435\u0446\u0430) \u043d\u0435\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435"

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 914
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 915
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    goto :goto_4

    :cond_3
    if-eq v0, v4, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    .line 918
    :goto_2
    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->val$codeHTML:I

    if-eq v4, v1, :cond_5

    const/4 v1, 0x1

    goto :goto_3

    :cond_5
    const/4 v1, 0x0

    :goto_3
    and-int/2addr v0, v1

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->val$codeHTML:I

    if-eq v1, v5, :cond_6

    const/4 v2, 0x1

    :cond_6
    and-int/2addr v0, v2

    if-eqz v0, :cond_7

    .line 920
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->val$codeHTML:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 921
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 922
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    :cond_7
    :goto_4
    return-void
.end method
