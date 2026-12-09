.class Ling/galgaev/quran/Q_VisualAya$Content$1;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_VisualAya$Content;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya$Content;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya$Content;)V
    .locals 0

    .line 1776
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content$1;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1779
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$1;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    return-void
.end method
