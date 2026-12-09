.class Ling/galgaev/quran/service/Quran_Audio_Service$1;
.super Landroid/content/BroadcastReceiver;
.source "Quran_Audio_Service.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 529
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$1;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 532
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$1;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$100(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    return-void
.end method
