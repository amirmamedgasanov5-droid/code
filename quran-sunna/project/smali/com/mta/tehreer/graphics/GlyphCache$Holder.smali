.class Lcom/mta/tehreer/graphics/GlyphCache$Holder;
.super Ljava/lang/Object;
.source "GlyphCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/graphics/GlyphCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/mta/tehreer/graphics/GlyphCache;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 76
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    const-wide/16 v2, 0x8

    div-long/2addr v0, v2

    long-to-int v1, v0

    .line 77
    new-instance v0, Lcom/mta/tehreer/graphics/GlyphCache;

    invoke-direct {v0, v1}, Lcom/mta/tehreer/graphics/GlyphCache;-><init>(I)V

    sput-object v0, Lcom/mta/tehreer/graphics/GlyphCache$Holder;->INSTANCE:Lcom/mta/tehreer/graphics/GlyphCache;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/mta/tehreer/graphics/GlyphCache;
    .locals 1

    .line 72
    sget-object v0, Lcom/mta/tehreer/graphics/GlyphCache$Holder;->INSTANCE:Lcom/mta/tehreer/graphics/GlyphCache;

    return-object v0
.end method
