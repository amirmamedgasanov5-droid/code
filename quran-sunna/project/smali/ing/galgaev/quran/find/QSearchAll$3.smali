.class Ling/galgaev/quran/find/QSearchAll$3;
.super Ljava/lang/Object;
.source "QSearchAll.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/find/QSearchAll;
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

    .line 146
    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll$3;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 149
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$3;->this$0:Ling/galgaev/quran/find/QSearchAll;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ling/galgaev/quran/find/QSearchAll;->access$202(Ling/galgaev/quran/find/QSearchAll;Z)Z

    .line 150
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$3;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-static {v0}, Ling/galgaev/quran/find/QSearchAll;->access$300(Ling/galgaev/quran/find/QSearchAll;)V

    return-void
.end method
