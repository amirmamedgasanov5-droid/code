.class Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$2;
.super Ljava/lang/Object;
.source "HadisNavaviPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)V
    .locals 0

    .line 265
    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 268
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    check-cast p1, [I

    .line 269
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->playNewPos([I)V

    return-void
.end method
