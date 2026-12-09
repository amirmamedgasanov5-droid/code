.class Ling/galgaev/quran/adapters/NamesPageObjectAdapter$1;
.super Ljava/lang/Object;
.source "NamesPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->dobavitOpisanie(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/NamesPageObjectAdapter;)V
    .locals 0

    .line 179
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 183
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ","

    .line 185
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 186
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 188
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    .line 187
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 190
    new-instance v0, Ling/galgaev/quran/common/StartQuranMode;

    iget-object v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-static {v3}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/NamesPageObjectAdapter;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3, v1, p1, v2}, Ling/galgaev/quran/common/StartQuranMode;-><init>(Landroid/content/Context;IIZ)V

    return-void
.end method
