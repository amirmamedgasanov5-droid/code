.class public final Lb0/n;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lf1/d;
.implements Lg1/z;


# static fields
.field public static final a0:Lb0/l;


# instance fields
.field public W:La0/e;

.field public X:Lh4/c;

.field public Y:Z

.field public Z:LV/v0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lb0/l;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lb0/n;->a0:Lb0/l;

    return-void
.end method


# virtual methods
.method public final C()LO3/B4;
    .locals 2

    sget-object v0, Le1/f;->a:Lf1/f;

    new-instance v1, Lf1/g;

    invoke-direct {v1, v0}, Lf1/g;-><init>(Lf1/f;)V

    iget-object v0, v1, Lf1/g;->b:Lv0/g0;

    invoke-virtual {v0, p0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-object v1
.end method

.method public final k1(Lb0/k;I)Z
    .locals 4

    const/4 v0, 0x5

    invoke-static {p2, v0}, Le1/d0;->g(II)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_4

    const/4 v0, 0x6

    invoke-static {p2, v0}, Le1/d0;->g(II)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x3

    invoke-static {p2, v0}, Le1/d0;->g(II)Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x4

    invoke-static {p2, v0}, Le1/d0;->g(II)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p2, v2}, Le1/d0;->g(II)Z

    move-result v0

    if-nez v0, :cond_5

    const/4 v0, 0x2

    invoke-static {p2, v0}, Le1/d0;->g(II)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Lazy list does not support beyond bounds layout for the specified direction"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    iget-object v0, p0, Lb0/n;->Z:LV/v0;

    sget-object v3, LV/v0;->I:LV/v0;

    if-ne v0, v3, :cond_5

    goto :goto_2

    :cond_4
    :goto_1
    iget-object v0, p0, Lb0/n;->Z:LV/v0;

    sget-object v3, LV/v0;->J:LV/v0;

    if-ne v0, v3, :cond_5

    :goto_2
    return v1

    :cond_5
    :goto_3
    invoke-virtual {p0, p2}, Lb0/n;->l1(I)Z

    move-result p2

    if-eqz p2, :cond_6

    iget p1, p1, Lb0/k;->b:I

    iget-object p2, p0, Lb0/n;->W:La0/e;

    iget-object p2, p2, La0/e;->a:La0/s;

    invoke-virtual {p2}, La0/s;->g()La0/n;

    move-result-object p2

    iget p2, p2, La0/n;->n:I

    sub-int/2addr p2, v2

    if-ge p1, p2, :cond_7

    :goto_4
    move v1, v2

    goto :goto_5

    :cond_6
    iget p1, p1, Lb0/k;->a:I

    if-lez p1, :cond_7

    goto :goto_4

    :cond_7
    :goto_5
    return v1
.end method

.method public final l1(I)Z
    .locals 3

    const/4 v0, 0x1

    invoke-static {p1, v0}, Le1/d0;->g(II)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    invoke-static {p1, v1}, Le1/d0;->g(II)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x5

    invoke-static {p1, v1}, Le1/d0;->g(II)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v0, p0, Lb0/n;->Y:Z

    goto :goto_0

    :cond_3
    const/4 v1, 0x6

    invoke-static {p1, v1}, Le1/d0;->g(II)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-boolean p1, p0, Lb0/n;->Y:Z

    if-nez p1, :cond_0

    goto :goto_0

    :cond_4
    const/4 v1, 0x3

    invoke-static {p1, v1}, Le1/d0;->g(II)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    iget-object p1, p1, Lg1/I;->g0:LD1/m;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_6

    if-ne p1, v0, :cond_5

    iget-boolean p1, p0, Lb0/n;->Y:Z

    if-nez p1, :cond_0

    goto :goto_0

    :cond_5
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_6
    iget-boolean v0, p0, Lb0/n;->Y:Z

    goto :goto_0

    :cond_7
    const/4 v1, 0x4

    invoke-static {p1, v1}, Le1/d0;->g(II)Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    iget-object p1, p1, Lg1/I;->g0:LD1/m;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_9

    if-ne p1, v0, :cond_8

    iget-boolean v0, p0, Lb0/n;->Y:Z

    goto :goto_0

    :cond_8
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_9
    iget-boolean p1, p0, Lb0/n;->Y:Z

    if-nez p1, :cond_0

    :goto_0
    return v0

    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Lazy list does not support beyond bounds layout for the specified direction"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 2

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget p3, p2, Le1/X;->I:I

    iget p4, p2, Le1/X;->J:I

    new-instance v0, LR2/B;

    const/4 v1, 0x6

    invoke-direct {v0, p2, v1}, LR2/B;-><init>(Le1/X;I)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, p4, p2, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
