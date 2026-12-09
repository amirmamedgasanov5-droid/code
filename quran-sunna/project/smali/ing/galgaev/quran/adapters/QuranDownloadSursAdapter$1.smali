.class Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$1;
.super Ljava/lang/Object;
.source "QuranDownloadSursAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;)V
    .locals 0

    .line 70
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 72
    check-cast p1, Landroid/widget/CheckBox;

    .line 75
    invoke-virtual {p1}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/SelectableRow_Obj;

    .line 76
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/objects/SelectableRow_Obj;->setSelected(Z)V

    return-void
.end method
