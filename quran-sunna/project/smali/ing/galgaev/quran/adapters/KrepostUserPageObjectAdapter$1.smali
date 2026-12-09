.class Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter$1;
.super Ljava/lang/Object;
.source "KrepostUserPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->dobavitKoran(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;)V
    .locals 0

    .line 499
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 503
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ","

    .line 505
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 506
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 507
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 519
    new-instance v0, Ling/galgaev/quran/common/StartQuranMode;

    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    invoke-static {v3}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3, v1, p1, v2}, Ling/galgaev/quran/common/StartQuranMode;-><init>(Landroid/content/Context;IIZ)V

    return-void
.end method
