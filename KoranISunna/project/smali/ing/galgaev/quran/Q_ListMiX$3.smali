.class Ling/galgaev/quran/Q_ListMiX$3;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_ListMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 683
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$3;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 686
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$3;->this$0:Ling/galgaev/quran/Q_ListMiX;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_ListMiX;->access$1202(Ling/galgaev/quran/Q_ListMiX;I)I

    return-void
.end method
