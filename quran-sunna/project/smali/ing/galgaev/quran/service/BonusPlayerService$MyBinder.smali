.class public Ling/galgaev/quran/service/BonusPlayerService$MyBinder;
.super Landroid/os/Binder;
.source "BonusPlayerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/BonusPlayerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyBinder"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/BonusPlayerService;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/service/BonusPlayerService;)V
    .locals 0

    .line 252
    iput-object p1, p0, Ling/galgaev/quran/service/BonusPlayerService$MyBinder;->this$0:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Ling/galgaev/quran/service/BonusPlayerService;
    .locals 1

    .line 254
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService$MyBinder;->this$0:Ling/galgaev/quran/service/BonusPlayerService;

    return-object v0
.end method
