.class Ling/galgaev/quran/Q_PaperPage$4;
.super Ljava/lang/Object;
.source "Q_PaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_PaperPage;->smoothScrollTo(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_PaperPage;

.field final synthetic val$scrollPos:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_PaperPage;I)V
    .locals 0

    .line 820
    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage$4;->this$0:Ling/galgaev/quran/Q_PaperPage;

    iput p2, p0, Ling/galgaev/quran/Q_PaperPage$4;->val$scrollPos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 826
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage$4;->this$0:Ling/galgaev/quran/Q_PaperPage;

    iget-object v0, v0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    const v1, 0x7f090299

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_PaperPage$Content;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const/4 v1, 0x0

    .line 828
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Ling/galgaev/quran/Q_PaperPage$4;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-static {v3}, Ling/galgaev/quran/Q_PaperPage;->access$500(Ling/galgaev/quran/Q_PaperPage;)Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    move-result-object v3

    invoke-virtual {v3}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->getImageHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 829
    iget v3, p0, Ling/galgaev/quran/Q_PaperPage$4;->val$scrollPos:I

    int-to-float v3, v3

    mul-float v3, v3, v2

    float-to-int v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method
