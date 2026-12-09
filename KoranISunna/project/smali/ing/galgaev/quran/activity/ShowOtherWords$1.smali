.class Ling/galgaev/quran/activity/ShowOtherWords$1;
.super Ljava/lang/Object;
.source "ShowOtherWords.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/ShowOtherWords;->setContentWords()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/ShowOtherWords;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/ShowOtherWords;)V
    .locals 0

    .line 241
    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$1;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 244
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords$1;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-static {v0}, Ling/galgaev/quran/activity/ShowOtherWords;->access$000(Ling/galgaev/quran/activity/ShowOtherWords;)I

    move-result v0

    add-int/lit8 v0, v0, 0x6

    int-to-float v0, v0

    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords$1;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    iget-object v1, v1, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWords:[Ljava/lang/String;

    array-length v1, v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 245
    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords$1;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-static {v1}, Ling/galgaev/quran/activity/ShowOtherWords;->access$100(Ling/galgaev/quran/activity/ShowOtherWords;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getWidth()I

    move-result v1

    int-to-float v2, v1

    mul-float v2, v2, v0

    float-to-int v0, v2

    sub-int/2addr v1, v0

    .line 247
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords$1;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-static {v0}, Ling/galgaev/quran/activity/ShowOtherWords;->access$200(Ling/galgaev/quran/activity/ShowOtherWords;)Landroid/widget/HorizontalScrollView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/HorizontalScrollView;->smoothScrollBy(II)V

    return-void
.end method
