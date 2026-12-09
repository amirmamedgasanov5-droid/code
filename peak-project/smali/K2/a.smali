.class public final synthetic LK2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/util/List;

.field public final synthetic K:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, LK2/a;->I:I

    iput-object p1, p0, LK2/a;->J:Ljava/util/List;

    iput-object p2, p0, LK2/a;->K:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    const/4 v0, 0x0

    iget-object v1, p0, LK2/a;->K:Ljava/lang/String;

    iget-object v2, p0, LK2/a;->J:Ljava/util/List;

    const-string v3, "m"

    const/4 v4, 0x1

    iget v5, p0, LK2/a;->I:I

    check-cast p1, LS4/f;

    packed-switch v5, :pswitch_data_0

    invoke-static {p1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, LS4/f;->a()Ljava/util/List;

    move-result-object p1

    check-cast p1, LS4/e;

    invoke-virtual {p1, v4}, LS4/e;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    sget-object v0, LK2/c;->a:Lv0/g0;

    invoke-static {v1}, LK2/c;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v2, "u:"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    :goto_0
    move-object p1, v0

    goto :goto_1

    :cond_1
    invoke-static {v1}, LK2/c;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    return-object p1

    :pswitch_0
    invoke-static {p1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, LS4/f;->a()Ljava/util/List;

    move-result-object v3

    check-cast v3, LS4/e;

    invoke-virtual {v3, v4}, LS4/e;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_4

    const/16 v3, 0x2c

    const/16 v5, 0x2e

    invoke-static {v2, v3, v5}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :try_start_0
    invoke-static {v2}, LS4/p;->c(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    double-to-int v2, v2

    goto :goto_2

    :cond_4
    move v2, v0

    :goto_2
    invoke-virtual {p1}, LS4/f;->a()Ljava/util/List;

    move-result-object p1

    check-cast p1, LS4/e;

    const/4 v3, 0x2

    invoke-virtual {p1, v3}, LS4/e;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    new-array v5, v4, [C

    const/16 v6, 0x7c

    aput-char v6, v5, v0

    invoke-static {p1, v5}, LS4/j;->v(Ljava/lang/CharSequence;[C)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v4, :cond_9

    const-string v6, "az"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    rem-int/lit8 v1, v2, 0xa

    rem-int/lit8 v2, v2, 0x64

    if-ne v1, v4, :cond_6

    const/16 v6, 0xb

    if-eq v2, v6, :cond_6

    goto :goto_4

    :cond_6
    if-gt v3, v1, :cond_8

    const/4 v0, 0x5

    if-ge v1, v0, :cond_8

    const/16 v0, 0xc

    if-gt v0, v2, :cond_7

    const/16 v0, 0xf

    if-ge v2, v0, :cond_7

    goto :goto_3

    :cond_7
    sub-int/2addr v5, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_4

    :cond_8
    :goto_3
    sub-int/2addr v5, v4

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_9
    :goto_4
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
