.class public Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;
.super Landroid/os/Binder;
.source "Quran_Audio_Service.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyBinder"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 240
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Ling/galgaev/quran/service/Quran_Audio_Service;
    .locals 1

    .line 242
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    return-object v0
.end method
