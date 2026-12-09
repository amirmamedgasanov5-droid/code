.class Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$1;
.super Ljava/lang/Object;
.source "PapperAyaPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)V
    .locals 0

    .line 253
    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "ivStranica ivStranica ivStranica  : "

    .line 256
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_PaperPage$Content;->myClick()V

    return-void
.end method
