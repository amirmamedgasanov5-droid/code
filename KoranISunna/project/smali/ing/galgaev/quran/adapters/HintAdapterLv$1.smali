.class Ling/galgaev/quran/adapters/HintAdapterLv$1;
.super Ljava/lang/Object;
.source "HintAdapterLv.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/HintAdapterLv;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

.field final synthetic val$ayaPos:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/HintAdapterLv;I)V
    .locals 0

    .line 89
    iput-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    iput p2, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->val$ayaPos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 92
    new-instance p1, Ling/galgaev/quran/objects/ModelShareQuran;

    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    invoke-static {v0}, Ling/galgaev/quran/adapters/HintAdapterLv;->access$000(Ling/galgaev/quran/adapters/HintAdapterLv;)I

    move-result v1

    iget v2, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->val$ayaPos:I

    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    iget-object v3, v0, Ling/galgaev/quran/adapters/HintAdapterLv;->suraKey:Ljava/lang/String;

    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    invoke-static {v0}, Ling/galgaev/quran/adapters/HintAdapterLv;->access$100(Ling/galgaev/quran/adapters/HintAdapterLv;)[Ljava/lang/String;

    move-result-object v0

    iget v4, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->val$ayaPos:I

    aget-object v4, v0, v4

    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    iget-object v5, v0, Ling/galgaev/quran/adapters/HintAdapterLv;->perevodKey:Ljava/lang/String;

    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    invoke-static {v0}, Ling/galgaev/quran/adapters/HintAdapterLv;->access$200(Ling/galgaev/quran/adapters/HintAdapterLv;)[Ljava/lang/String;

    move-result-object v0

    iget v6, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->val$ayaPos:I

    aget-object v6, v0, v6

    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    iget-object v7, v0, Ling/galgaev/quran/adapters/HintAdapterLv;->tafsirKey:Ljava/lang/String;

    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    invoke-static {v0}, Ling/galgaev/quran/adapters/HintAdapterLv;->access$300(Ling/galgaev/quran/adapters/HintAdapterLv;)[Ljava/lang/String;

    move-result-object v0

    iget v8, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->val$ayaPos:I

    aget-object v8, v0, v8

    move-object v0, p1

    invoke-direct/range {v0 .. v8}, Ling/galgaev/quran/objects/ModelShareQuran;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    new-instance v0, Ling/galgaev/quran/common/SharingCopyQuran;

    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv$1;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    invoke-static {v1}, Ling/galgaev/quran/adapters/HintAdapterLv;->access$400(Ling/galgaev/quran/adapters/HintAdapterLv;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ling/galgaev/quran/common/SharingCopyQuran;-><init>(Landroid/content/Context;Ling/galgaev/quran/objects/ModelShareQuran;)V

    invoke-virtual {v0}, Ling/galgaev/quran/common/SharingCopyQuran;->shareNow()V

    return-void
.end method
