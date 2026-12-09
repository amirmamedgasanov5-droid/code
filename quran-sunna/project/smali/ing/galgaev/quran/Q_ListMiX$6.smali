.class Ling/galgaev/quran/Q_ListMiX$6;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_ListMiX;->custumBokovoiLeftListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 1256
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$6;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1260
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 1261
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$6;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    const/16 v1, 0x33e

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->scrollListBy(I)V

    goto :goto_0

    .line 1263
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$6;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    :goto_0
    return-void
.end method
