.class Ling/galgaev/quran/Q_ListMiX$7$1;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_ListMiX$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/Q_ListMiX$7;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX$7;)V
    .locals 0

    .line 1558
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$7$1;->this$1:Ling/galgaev/quran/Q_ListMiX$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1561
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$7$1;->this$1:Ling/galgaev/quran/Q_ListMiX$7;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX$7;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX$7$1;->this$1:Ling/galgaev/quran/Q_ListMiX$7;

    iget v1, v1, Ling/galgaev/quran/Q_ListMiX$7;->val$ayaPerehod:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method
