.class Ling/galgaev/quran/common/WordByWordTahrir$1;
.super Ljava/lang/Object;
.source "WordByWordTahrir.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/WordByWordTahrir;->setWords(Lcom/nex3z/flowlayout/FlowLayout;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/WordByWordTahrir;

.field final synthetic val$inx:I

.field final synthetic val$nAya:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/WordByWordTahrir;II)V
    .locals 0

    .line 123
    iput-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir$1;->this$0:Ling/galgaev/quran/common/WordByWordTahrir;

    iput p2, p0, Ling/galgaev/quran/common/WordByWordTahrir$1;->val$nAya:I

    iput p3, p0, Ling/galgaev/quran/common/WordByWordTahrir$1;->val$inx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 126
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir$1;->this$0:Ling/galgaev/quran/common/WordByWordTahrir;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir$1;->val$nAya:I

    iget v1, p0, Ling/galgaev/quran/common/WordByWordTahrir$1;->val$inx:I

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/common/WordByWordTahrir;->access$000(Ling/galgaev/quran/common/WordByWordTahrir;II)V

    return-void
.end method
