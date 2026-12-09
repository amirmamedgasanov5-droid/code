.class public Ling/galgaev/quran/service/RecordService$RecordBinder;
.super Landroid/os/Binder;
.source "RecordService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/RecordService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RecordBinder"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/RecordService;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/service/RecordService;)V
    .locals 0

    .line 51
    iput-object p1, p0, Ling/galgaev/quran/service/RecordService$RecordBinder;->this$0:Ling/galgaev/quran/service/RecordService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getRecordService()Ling/galgaev/quran/service/RecordService;
    .locals 1

    .line 53
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService$RecordBinder;->this$0:Ling/galgaev/quran/service/RecordService;

    return-object v0
.end method
