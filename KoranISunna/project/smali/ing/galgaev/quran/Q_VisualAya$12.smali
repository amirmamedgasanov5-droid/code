.class Ling/galgaev/quran/Q_VisualAya$12;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_VisualAya;->onBackPressed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya;)V
    .locals 0

    .line 1707
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$12;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1710
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$12;->this$0:Ling/galgaev/quran/Q_VisualAya;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ling/galgaev/quran/Q_VisualAya;->nazhalOdinRaz:Z

    return-void
.end method
