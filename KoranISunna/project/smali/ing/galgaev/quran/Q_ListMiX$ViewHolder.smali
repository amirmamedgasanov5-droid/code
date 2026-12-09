.class Ling/galgaev/quran/Q_ListMiX$ViewHolder;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_ListMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field Aya_pic:Landroid/widget/ImageView;

.field textArabic:Lcom/mta/tehreer/widget/TLabel;

.field textNumber:Landroid/widget/TextView;

.field textPerevod:Landroid/widget/TextView;

.field textTafsir:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;

.field viewColoring:Landroid/view/View;

.field wordFrame:Lcom/nex3z/flowlayout/FlowLayout;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 522
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
