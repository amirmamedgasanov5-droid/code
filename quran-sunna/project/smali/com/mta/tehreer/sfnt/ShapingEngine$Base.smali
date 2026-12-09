.class Lcom/mta/tehreer/sfnt/ShapingEngine$Base;
.super Ljava/lang/Object;
.source "ShapingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/sfnt/ShapingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Base"
.end annotation


# instance fields
.field features:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/mta/tehreer/sfnt/OpenTypeFeature;",
            ">;"
        }
    .end annotation
.end field

.field typeface:Lcom/mta/tehreer/graphics/Typeface;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 108
    iput-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 109
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;->features:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mta/tehreer/sfnt/ShapingEngine$1;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;-><init>()V

    return-void
.end method
