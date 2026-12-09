.class Lcom/mta/tehreer/graphics/TypefaceManager$TypefaceComparator;
.super Ljava/lang/Object;
.source "TypefaceManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/graphics/TypefaceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TypefaceComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/mta/tehreer/graphics/Typeface;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mta/tehreer/graphics/TypefaceManager$1;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/TypefaceManager$TypefaceComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/graphics/Typeface;)I
    .locals 2

    .line 40
    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/Typeface;->getFamilyName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/mta/tehreer/graphics/Typeface;->getFamilyName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 42
    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/Typeface;->getStyleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/mta/tehreer/graphics/Typeface;->getStyleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 37
    check-cast p1, Lcom/mta/tehreer/graphics/Typeface;

    check-cast p2, Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {p0, p1, p2}, Lcom/mta/tehreer/graphics/TypefaceManager$TypefaceComparator;->compare(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/graphics/Typeface;)I

    move-result p1

    return p1
.end method
