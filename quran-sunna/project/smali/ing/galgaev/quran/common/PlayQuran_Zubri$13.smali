.class Ling/galgaev/quran/common/PlayQuran_Zubri$13;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 1613
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$13;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1615
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$13;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2600(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 1616
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$13;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1500(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V

    return-void
.end method
