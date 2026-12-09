.class public Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;
.super Ljava/lang/Object;
.source "ZubriRightPanelRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Item"
.end annotation


# instance fields
.field public imageResID:I

.field public invisibleChildren:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;",
            ">;"
        }
    .end annotation
.end field

.field public text:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 306
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    iput p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->type:I

    .line 311
    iput-object p2, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 315
    iput v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->type:I

    .line 316
    iput-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    .line 317
    iput p2, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->imageResID:I

    return-void
.end method
