.class public Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;
.super Landroid/os/Binder;
.source "Quran_Audio_Service_rel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyBinder"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 199
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Ling/galgaev/quran/service/Quran_Audio_Service_rel;
    .locals 1

    .line 201
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    return-object v0
.end method
