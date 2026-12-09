.class public Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;
.super Ljava/lang/Object;
.source "MainLeftPanelRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Item"
.end annotation


# instance fields
.field public invisibleChildren:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;",
            ">;"
        }
    .end annotation
.end field

.field public text:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    iput p1, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->type:I

    .line 231
    iput-object p2, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 235
    iput v0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->type:I

    .line 236
    iput-object p1, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    return-void
.end method
