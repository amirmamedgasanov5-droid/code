.class Ling/galgaev/quran/common/PlayQuran_Zubri$23;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->restoreBottoms(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

.field final synthetic val$bufCountVal:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V
    .locals 0

    .line 1989
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$23;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$23;->val$bufCountVal:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1992
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$23;->val$bufCountVal:I

    .line 1993
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$23;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3200(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 1994
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "!!!!!!!!!!!!!!!!!!!!!!!!! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$23;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3300(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    if-le v0, v1, :cond_0

    const/4 v0, 0x6

    .line 1998
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$23;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantity:Landroid/widget/Spinner;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return-void
.end method
