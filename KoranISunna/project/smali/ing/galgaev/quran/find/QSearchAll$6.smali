.class Ling/galgaev/quran/find/QSearchAll$6;
.super Ljava/lang/Object;
.source "QSearchAll.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/find/QSearchAll;->loadPref()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/find/QSearchAll;


# direct methods
.method constructor <init>(Ling/galgaev/quran/find/QSearchAll;)V
    .locals 0

    .line 255
    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll$6;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;)I
    .locals 1

    .line 257
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$6;->this$0:Ling/galgaev/quran/find/QSearchAll;

    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-virtual {v0, p1}, Ling/galgaev/quran/find/QSearchAll;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$6;->this$0:Ling/galgaev/quran/find/QSearchAll;

    iget p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-virtual {v0, p2}, Ling/galgaev/quran/find/QSearchAll;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 255
    check-cast p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    check-cast p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/find/QSearchAll$6;->compare(Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;)I

    move-result p1

    return p1
.end method
