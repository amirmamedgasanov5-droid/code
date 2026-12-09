.class Ling/galgaev/quran/objects/QuranSort_Objs$1;
.super Ljava/lang/Object;
.source "QuranSort_Objs.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/objects/QuranSort_Objs;->sortChrono()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ling/galgaev/quran/objects/QuranSort_oneObjc;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/objects/QuranSort_Objs;


# direct methods
.method constructor <init>(Ling/galgaev/quran/objects/QuranSort_Objs;)V
    .locals 0

    .line 133
    iput-object p1, p0, Ling/galgaev/quran/objects/QuranSort_Objs$1;->this$0:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ling/galgaev/quran/objects/QuranSort_oneObjc;Ling/galgaev/quran/objects/QuranSort_oneObjc;)I
    .locals 2

    .line 135
    iget v0, p1, Ling/galgaev/quran/objects/QuranSort_oneObjc;->chrono:I

    iget v1, p2, Ling/galgaev/quran/objects/QuranSort_oneObjc;->chrono:I

    if-ge v0, v1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    iget p1, p1, Ling/galgaev/quran/objects/QuranSort_oneObjc;->chrono:I

    iget p2, p2, Ling/galgaev/quran/objects/QuranSort_oneObjc;->chrono:I

    if-ne p1, p2, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 133
    check-cast p1, Ling/galgaev/quran/objects/QuranSort_oneObjc;

    check-cast p2, Ling/galgaev/quran/objects/QuranSort_oneObjc;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/objects/QuranSort_Objs$1;->compare(Ling/galgaev/quran/objects/QuranSort_oneObjc;Ling/galgaev/quran/objects/QuranSort_oneObjc;)I

    move-result p1

    return p1
.end method
