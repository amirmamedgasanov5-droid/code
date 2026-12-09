.class Ling/galgaev/quran/find/QSearchAll$7;
.super Ljava/lang/Object;
.source "QSearchAll.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/find/QSearchAll;->afterAllFind()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/find/QSearchAll;


# direct methods
.method constructor <init>(Ling/galgaev/quran/find/QSearchAll;)V
    .locals 0

    .line 635
    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll$7;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 637
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$7;->this$0:Ling/galgaev/quran/find/QSearchAll;

    iget-object v0, v0, Ling/galgaev/quran/find/QSearchAll;->tvKolFaindov:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e \u0441\u043e\u0432\u043f\u0430\u0434\u0435\u043d\u0438\u0439 - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll$7;->this$0:Ling/galgaev/quran/find/QSearchAll;

    iget v2, v2, Ling/galgaev/quran/find/QSearchAll;->chetNaidennogo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
