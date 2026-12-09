.class public final Lb0/B;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:[Lb0/y;

.field public b:LD1/a;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public final synthetic h:Landroidx/compose/foundation/lazy/layout/b;


# direct methods
.method public constructor <init>(Landroidx/compose/foundation/lazy/layout/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb0/B;->h:Landroidx/compose/foundation/lazy/layout/b;

    sget-object p1, Lb0/D;->a:[Lb0/y;

    iput-object p1, p0, Lb0/B;->a:[Lb0/y;

    const/4 p1, 0x1

    iput p1, p0, Lb0/B;->e:I

    return-void
.end method

.method public static b(Lb0/B;La0/o;LU4/w;LO0/z;II)V
    .locals 8

    iget-object v0, p0, Lb0/B;->h:Landroidx/compose/foundation/lazy/layout/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, La0/o;->b(I)J

    move-result-wide v0

    iget-boolean v2, p1, La0/o;->c:Z

    if-nez v2, :cond_0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    :goto_0
    long-to-int v0, v0

    move v7, v0

    goto :goto_1

    :cond_0
    const/16 v2, 0x20

    shr-long/2addr v0, v2

    goto :goto_0

    :goto_1
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v7}, Lb0/B;->a(La0/o;LU4/w;LO0/z;III)V

    return-void
.end method


# virtual methods
.method public final a(La0/o;LU4/w;LO0/z;III)V
    .locals 6

    iget-object v0, p0, Lb0/B;->a:[Lb0/y;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    if-eqz v5, :cond_0

    iget-boolean v5, v5, Lb0/y;->g:Z

    if-ne v5, v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iput p4, p0, Lb0/B;->f:I

    iput p5, p0, Lb0/B;->g:I

    :goto_1
    iget-object p4, p1, La0/o;->b:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p5

    iget-object v0, p0, Lb0/B;->a:[Lb0/y;

    array-length v0, v0

    :goto_2
    if-ge p5, v0, :cond_3

    iget-object v1, p0, Lb0/B;->a:[Lb0/y;

    aget-object v1, v1, p5

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lb0/y;->c()V

    :cond_2
    add-int/lit8 p5, p5, 0x1

    goto :goto_2

    :cond_3
    iget-object p5, p0, Lb0/B;->a:[Lb0/y;

    array-length p5, p5

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    if-eq p5, v0, :cond_4

    iget-object p5, p0, Lb0/B;->a:[Lb0/y;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p5, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p5

    const-string v0, "copyOf(...)"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p5, [Lb0/y;

    iput-object p5, p0, Lb0/B;->a:[Lb0/y;

    :cond_4
    new-instance p5, LD1/a;

    iget-wide v0, p1, La0/o;->o:J

    invoke-direct {p5, v0, v1}, LD1/a;-><init>(J)V

    iput-object p5, p0, Lb0/B;->b:LD1/a;

    iput p6, p0, Lb0/B;->c:I

    iput v2, p0, Lb0/B;->d:I

    iput v4, p0, Lb0/B;->e:I

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p1

    :goto_3
    if-ge v2, p1, :cond_9

    invoke-interface {p4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Le1/X;

    invoke-virtual {p5}, Le1/X;->U()Ljava/lang/Object;

    move-result-object p5

    instance-of p6, p5, Lb0/j;

    const/4 v0, 0x0

    if-eqz p6, :cond_5

    check-cast p5, Lb0/j;

    goto :goto_4

    :cond_5
    move-object p5, v0

    :goto_4
    if-nez p5, :cond_7

    iget-object p5, p0, Lb0/B;->a:[Lb0/y;

    aget-object p5, p5, v2

    if-eqz p5, :cond_6

    invoke-virtual {p5}, Lb0/y;->c()V

    :cond_6
    iget-object p5, p0, Lb0/B;->a:[Lb0/y;

    aput-object v0, p5, v2

    goto :goto_5

    :cond_7
    iget-object p6, p0, Lb0/B;->a:[Lb0/y;

    aget-object p6, p6, v2

    if-nez p6, :cond_8

    new-instance p6, Lb0/y;

    new-instance v0, LA2/e;

    iget-object v1, p0, Lb0/B;->h:Landroidx/compose/foundation/lazy/layout/b;

    const/16 v3, 0x11

    invoke-direct {v0, v3, v1}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-direct {p6, p2, p3, v0}, Lb0/y;-><init>(LU4/w;LO0/z;LA2/e;)V

    iget-object v0, p0, Lb0/B;->a:[Lb0/y;

    aput-object p6, v0, v2

    :cond_8
    iget-object v0, p5, Lb0/j;->W:LR/z;

    iput-object v0, p6, Lb0/y;->d:LR/z;

    iget-object v0, p5, Lb0/j;->X:LR/z;

    iput-object v0, p6, Lb0/y;->e:LR/z;

    iget-object p5, p5, Lb0/j;->Y:LR/z;

    iput-object p5, p6, Lb0/y;->f:LR/z;

    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_9
    return-void
.end method
