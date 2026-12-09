.class Ling/galgaev/quran/Q_ListMiX$7;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;

.field final synthetic val$ayaPerehod:I

.field final synthetic val$suraPerehod:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;II)V
    .locals 0

    .line 1545
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iput p2, p0, Ling/galgaev/quran/Q_ListMiX$7;->val$ayaPerehod:I

    iput p3, p0, Ling/galgaev/quran/Q_ListMiX$7;->val$suraPerehod:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1548
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " someEvent  suraPerehod,\u0430yaPerehod. = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/Q_ListMiX$7;->val$ayaPerehod:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1550
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_ListMiX;->access$2302(Ling/galgaev/quran/Q_ListMiX;I)I

    .line 1551
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_ListMiX;->access$2402(Ling/galgaev/quran/Q_ListMiX;I)I

    .line 1552
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX$7;->val$suraPerehod:I

    iput v1, v0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    .line 1555
    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_ListMiX;->getSuraFromResourcesToString(I)V

    .line 1556
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v1, v1, Ling/galgaev/quran/Q_ListMiX;->effadapter:Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1558
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    new-instance v1, Ling/galgaev/quran/Q_ListMiX$7$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_ListMiX$7$1;-><init>(Ling/galgaev/quran/Q_ListMiX$7;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ListView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1566
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v0}, Ling/galgaev/quran/Q_ListMiX;->access$2500(Ling/galgaev/quran/Q_ListMiX;)Ling/galgaev/quran/common/PlayQuran_ListMiX;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v1, v1, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    iget v2, p0, Ling/galgaev/quran/Q_ListMiX$7;->val$ayaPerehod:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->resumePlayerSD(II)V

    .line 1572
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v1, v0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    iget v2, p0, Ling/galgaev/quran/Q_ListMiX$7;->val$ayaPerehod:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/Q_ListMiX;->saveSuraAyaNum(II)V

    return-void
.end method
