.class public final Lo1/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final J:Lo1/e;

.field public static final K:Lo1/e;

.field public static final L:Lo1/e;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lo1/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lo1/e;-><init>(I)V

    sput-object v0, Lo1/e;->J:Lo1/e;

    new-instance v0, Lo1/e;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lo1/e;-><init>(I)V

    sput-object v0, Lo1/e;->K:Lo1/e;

    new-instance v0, Lo1/e;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lo1/e;-><init>(I)V

    sput-object v0, Lo1/e;->L:Lo1/e;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lo1/e;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    iget v0, p0, Lo1/e;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lx4/f;

    check-cast p2, Lx4/f;

    iget-object v0, p1, Lx4/f;->I:Ljava/lang/Object;

    check-cast v0, LN0/c;

    iget v0, v0, LN0/c;->b:F

    iget-object v1, p2, Lx4/f;->I:Ljava/lang/Object;

    check-cast v1, LN0/c;

    iget v1, v1, LN0/c;->b:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lx4/f;->I:Ljava/lang/Object;

    check-cast p1, LN0/c;

    iget p1, p1, LN0/c;->d:F

    iget-object p2, p2, Lx4/f;->I:Ljava/lang/Object;

    check-cast p2, LN0/c;

    iget p2, p2, LN0/c;->d:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    :goto_0
    return v0

    :pswitch_0
    check-cast p1, Lo1/o;

    check-cast p2, Lo1/o;

    invoke-virtual {p1}, Lo1/o;->h()LN0/c;

    move-result-object p1

    invoke-virtual {p2}, Lo1/o;->h()LN0/c;

    move-result-object p2

    iget v0, p2, LN0/c;->c:F

    iget v1, p1, LN0/c;->c:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget v0, p1, LN0/c;->b:F

    iget v1, p2, LN0/c;->b:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iget v0, p1, LN0/c;->d:F

    iget v1, p2, LN0/c;->d:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    iget p2, p2, LN0/c;->a:F

    iget p1, p1, LN0/c;->a:F

    invoke-static {p2, p1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    :goto_1
    return v0

    :pswitch_1
    check-cast p1, Lo1/o;

    check-cast p2, Lo1/o;

    invoke-virtual {p1}, Lo1/o;->h()LN0/c;

    move-result-object p1

    invoke-virtual {p2}, Lo1/o;->h()LN0/c;

    move-result-object p2

    iget v0, p1, LN0/c;->a:F

    iget v1, p2, LN0/c;->a:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    iget v0, p1, LN0/c;->b:F

    iget v1, p2, LN0/c;->b:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    iget v0, p1, LN0/c;->d:F

    iget v1, p2, LN0/c;->d:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    iget p1, p1, LN0/c;->c:F

    iget p2, p2, LN0/c;->c:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    :goto_2
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
