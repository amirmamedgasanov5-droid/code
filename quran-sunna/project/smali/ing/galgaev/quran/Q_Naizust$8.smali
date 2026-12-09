.class Ling/galgaev/quran/Q_Naizust$8;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust;->setGreyBackAllListItems()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_Naizust;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_Naizust;)V
    .locals 0

    .line 1342
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$8;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1346
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$8;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    new-instance v1, Ling/galgaev/quran/Q_Naizust$8$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_Naizust$8$1;-><init>(Ling/galgaev/quran/Q_Naizust$8;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
