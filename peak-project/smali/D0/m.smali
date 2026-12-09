.class public abstract LD0/m;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Ljava/lang/StackTraceElement;

.field public static final b:LD0/o;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 4

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/StackTraceElement;

    sput-object v0, LD0/m;->a:[Ljava/lang/StackTraceElement;

    new-instance v0, LD0/o;

    const/4 v1, 0x0

    new-array v2, v1, [J

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2, v3}, LD0/o;-><init>(I[J[Ljava/lang/Object;)V

    sput-object v0, LD0/m;->b:LD0/o;

    return-void
.end method

.method public static final a(II)I
    .locals 0

    rem-int/lit8 p1, p1, 0xa

    mul-int/lit8 p1, p1, 0x3

    add-int/lit8 p1, p1, 0x1

    shl-int/2addr p0, p1

    return p0
.end method

.method public static final b()J
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    return-wide v0
.end method

.method public static final c(Lv0/r;LK4/e;)V
    .locals 1

    const-string v0, "null cannot be cast to non-null type kotlin.Function2<androidx.compose.runtime.Composer, kotlin.Int, kotlin.Unit>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-static {v0, p1}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    check-cast p1, LK4/e;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, p0, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static final d(ILx4/c;Lv0/r;)LD0/g;
    .locals 4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    new-instance v0, LD0/g;

    invoke-direct {v0, p0, p1, v2}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v0, LD0/g;

    iget-object p0, v0, LD0/g;->K:Ljava/lang/Object;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    iget-object p0, v0, LD0/g;->K:Ljava/lang/Object;

    const/4 p2, 0x0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move v2, p2

    :goto_0
    iput-object p1, v0, LD0/g;->K:Ljava/lang/Object;

    if-nez v2, :cond_6

    iget-boolean p0, v0, LD0/g;->J:Z

    if-eqz p0, :cond_6

    iget-object p0, v0, LD0/g;->L:Lv0/p0;

    const/4 p1, 0x0

    if-eqz p0, :cond_3

    iget-object v1, p0, Lv0/p0;->a:Lv0/x;

    if-eqz v1, :cond_2

    invoke-virtual {v1, p0, p1}, Lv0/x;->s(Lv0/p0;Ljava/lang/Object;)Lv0/O;

    :cond_2
    iput-object p1, v0, LD0/g;->L:Lv0/p0;

    :cond_3
    iget-object p0, v0, LD0/g;->M:Ljava/util/ArrayList;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_1
    if-ge p2, v1, :cond_5

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv0/p0;

    iget-object v3, v2, Lv0/p0;->a:Lv0/x;

    if-eqz v3, :cond_4

    invoke-virtual {v3, v2, p1}, Lv0/x;->s(Lv0/p0;Ljava/lang/Object;)Lv0/O;

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    :cond_6
    return-object v0
.end method

.method public static final e(Lv0/p0;Lv0/p0;)Z
    .locals 1

    if-eqz p0, :cond_1

    instance-of v0, p0, Lv0/p0;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lv0/p0;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lv0/p0;->c:Lv0/a;

    iget-object p1, p1, Lv0/p0;->c:Lv0/a;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
