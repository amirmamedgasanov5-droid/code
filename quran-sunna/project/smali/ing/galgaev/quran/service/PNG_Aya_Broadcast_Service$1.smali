.class Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service$1;
.super Ljava/lang/Object;
.source "PNG_Aya_Broadcast_Service.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service;->downloadPNG()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service;)V
    .locals 0

    .line 100
    iput-object p1, p0, Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service$1;->this$0:Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 103
    iget-object v0, p0, Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service$1;->this$0:Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service;->zagruzkaFaila()V

    return-void
.end method
