.class public Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;
.super Ljava/lang/Object;
.source "QuranRightPaneListMiXRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;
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
            "Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;",
            ">;"
        }
    .end annotation
.end field

.field public text:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 271
    iput p1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->type:I

    .line 272
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 276
    iput v0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->type:I

    .line 277
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->text:Ljava/lang/String;

    .line 278
    iput p2, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->imageResID:I

    return-void
.end method
