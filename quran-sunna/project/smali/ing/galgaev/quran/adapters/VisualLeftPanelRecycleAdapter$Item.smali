.class public Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;
.super Ljava/lang/Object;
.source "VisualLeftPanelRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;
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
            "Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;",
            ">;"
        }
    .end annotation
.end field

.field public text:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 245
    iput p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->type:I

    .line 246
    iput-object p2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 250
    iput v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->type:I

    .line 251
    iput-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    .line 252
    iput p2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->imageResID:I

    return-void
.end method
