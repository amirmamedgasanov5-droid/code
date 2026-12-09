.class public final LD0/k;
.super LA0/c;
.source "SourceFile"

# interfaces
.implements Lv0/l0;


# static fields
.field public static final L:LD0/k;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LD0/k;

    sget-object v1, LA0/n;->e:LA0/n;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LA0/c;-><init>(LA0/n;I)V

    sput-object v0, LD0/k;->L:LD0/k;

    return-void
.end method


# virtual methods
.method public final b(Lv0/o0;Lv0/W0;)LD0/k;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    iget-object v2, p0, LA0/c;->I:LA0/n;

    invoke-virtual {v2, p1, v0, p2, v1}, LA0/n;->u(Ljava/lang/Object;ILjava/lang/Object;I)LA0/m;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    new-instance p2, LD0/k;

    iget-object v0, p1, LA0/m;->b:Ljava/lang/Object;

    check-cast v0, LA0/n;

    iget v1, p0, LA0/c;->J:I

    iget p1, p1, LA0/m;->a:I

    add-int/2addr v1, p1

    invoke-direct {p2, v0, v1}, LA0/c;-><init>(LA0/n;I)V

    return-object p2
.end method

.method public final bridge containsKey(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lv0/o0;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    check-cast p1, Lv0/o0;

    invoke-super {p0, p1}, LA0/c;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final bridge containsValue(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lv0/W0;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    check-cast p1, Lv0/W0;

    invoke-super {p0, p1}, Ly4/e;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final bridge get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    instance-of v0, p1, Lv0/o0;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    check-cast p1, Lv0/o0;

    invoke-super {p0, p1}, LA0/c;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/W0;

    return-object p1
.end method

.method public final bridge getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    instance-of v0, p1, Lv0/o0;

    if-nez v0, :cond_0

    return-object p2

    :cond_0
    check-cast p1, Lv0/o0;

    check-cast p2, Lv0/W0;

    invoke-super {p0, p1, p2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/W0;

    return-object p1
.end method
