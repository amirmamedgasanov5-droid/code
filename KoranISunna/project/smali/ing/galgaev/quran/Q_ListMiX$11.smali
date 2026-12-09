.class Ling/galgaev/quran/Q_ListMiX$11;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_ListMiX;->startDialogDelayedTime(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;

.field final synthetic val$isStar:Z

.field final synthetic val$nomAyaPOS:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;ZI)V
    .locals 0

    .line 2113
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$11;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iput-boolean p2, p0, Ling/galgaev/quran/Q_ListMiX$11;->val$isStar:Z

    iput p3, p0, Ling/galgaev/quran/Q_ListMiX$11;->val$nomAyaPOS:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2116
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX$11;->val$isStar:Z

    if-eqz v0, :cond_0

    .line 2117
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$11;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v1, v0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    iget v2, p0, Ling/galgaev/quran/Q_ListMiX$11;->val$nomAyaPOS:I

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/Q_ListMiX;->showAddStarDialog(Landroid/content/Context;II)V

    goto :goto_0

    .line 2119
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$11;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v1, v0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_ListMiX;->showPereitiDialog(I)V

    :goto_0
    return-void
.end method
