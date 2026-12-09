.class Ling/galgaev/quran/common/WordByWord$5;
.super Ljava/lang/Object;
.source "WordByWord.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/WordByWord;->setBihindPicWordsLinLay(Landroid/widget/LinearLayout;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/WordByWord;

.field final synthetic val$inx:I

.field final synthetic val$nAya:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/WordByWord;II)V
    .locals 0

    .line 593
    iput-object p1, p0, Ling/galgaev/quran/common/WordByWord$5;->this$0:Ling/galgaev/quran/common/WordByWord;

    iput p2, p0, Ling/galgaev/quran/common/WordByWord$5;->val$nAya:I

    iput p3, p0, Ling/galgaev/quran/common/WordByWord$5;->val$inx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 596
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord$5;->this$0:Ling/galgaev/quran/common/WordByWord;

    iget v0, p0, Ling/galgaev/quran/common/WordByWord$5;->val$nAya:I

    iget v1, p0, Ling/galgaev/quran/common/WordByWord$5;->val$inx:I

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/common/WordByWord;->access$000(Ling/galgaev/quran/common/WordByWord;II)V

    return-void
.end method
