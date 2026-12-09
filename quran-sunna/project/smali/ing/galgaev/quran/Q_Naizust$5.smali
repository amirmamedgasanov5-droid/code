.class Ling/galgaev/quran/Q_Naizust$5;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust;->perehodSura(II)V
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

    .line 1012
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1016
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$300(Ling/galgaev/quran/Q_Naizust;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1017
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$400(Ling/galgaev/quran/Q_Naizust;)V

    .line 1020
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    new-instance v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$300(Ling/galgaev/quran/Q_Naizust;)Ljava/util/ArrayList;

    move-result-object v2

    iget-object v3, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v3}, Ling/galgaev/quran/Q_Naizust;->access$200(Ling/galgaev/quran/Q_Naizust;)I

    move-result v3

    invoke-direct {v1, v0, v2, v3}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;I)V

    iput-object v1, v0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    .line 1022
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$100(Ling/galgaev/quran/Q_Naizust;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1023
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$100(Ling/galgaev/quran/Q_Naizust;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object v0

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriFace;->stateStop()V

    .line 1024
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$100(Ling/galgaev/quran/Q_Naizust;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object v0

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriFace;->destroyPlayer()V

    .line 1027
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_Naizust;->getNewPlayer()Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_Naizust;->access$102(Ling/galgaev/quran/Q_Naizust;Ling/galgaev/quran/intrface/PlayerZubriFace;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 1028
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust$5;->this$0:Ling/galgaev/quran/Q_Naizust;

    iget-object v1, v1, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method
