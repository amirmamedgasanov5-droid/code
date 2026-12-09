.class public final Lw0/j;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/j;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/j;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/j;->c:Lw0/j;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 7

    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, LD0/h;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/a;

    const-string v1, "null cannot be cast to non-null type androidx.compose.runtime.Applier<kotlin.Any?>"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Lv0/F0;->c(Lv0/a;)I

    move-result p1

    iget v1, p3, Lv0/F0;->t:I

    if-ge v1, p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, p4

    :goto_0
    const-string v2, "Check failed"

    if-nez v1, :cond_1

    invoke-static {v2}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_1
    invoke-static {p3, p2, p1}, LP3/V4;->a(Lv0/F0;Lv0/c;I)V

    iget v1, p3, Lv0/F0;->t:I

    iget v3, p3, Lv0/F0;->v:I

    :goto_1
    if-ltz v3, :cond_2

    invoke-virtual {p3, v3}, Lv0/F0;->x(I)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p3, Lv0/F0;->b:[I

    invoke-virtual {p3, v4, v3}, Lv0/F0;->D([II)I

    move-result v3

    goto :goto_1

    :cond_2
    add-int/2addr v3, v0

    move v4, p4

    :goto_2
    if-ge v3, v1, :cond_6

    invoke-virtual {p3, v1, v3}, Lv0/F0;->u(II)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {p3, v3}, Lv0/F0;->x(I)Z

    move-result v5

    if-eqz v5, :cond_3

    move v4, p4

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    invoke-virtual {p3, v3}, Lv0/F0;->x(I)Z

    move-result v5

    if-eqz v5, :cond_5

    move v5, v0

    goto :goto_3

    :cond_5
    iget-object v5, p3, Lv0/F0;->b:[I

    invoke-virtual {p3, v3}, Lv0/F0;->r(I)I

    move-result v6

    mul-int/lit8 v6, v6, 0x5

    add-int/lit8 v6, v6, 0x1

    aget v5, v5, v6

    const v6, 0x3ffffff

    and-int/2addr v5, v6

    :goto_3
    add-int/2addr v4, v5

    invoke-virtual {p3, v3}, Lv0/F0;->t(I)I

    move-result v5

    add-int/2addr v3, v5

    goto :goto_2

    :cond_6
    :goto_4
    iget v1, p3, Lv0/F0;->t:I

    if-ge v1, p1, :cond_9

    invoke-virtual {p3, p1, v1}, Lv0/F0;->u(II)Z

    move-result v1

    if-eqz v1, :cond_8

    iget v1, p3, Lv0/F0;->t:I

    iget v3, p3, Lv0/F0;->u:I

    if-ge v1, v3, :cond_7

    iget-object v3, p3, Lv0/F0;->b:[I

    invoke-virtual {p3, v1}, Lv0/F0;->r(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x5

    add-int/2addr v1, v0

    aget v1, v3, v1

    const/high16 v3, 0x40000000    # 2.0f

    and-int/2addr v1, v3

    if-eqz v1, :cond_7

    iget v1, p3, Lv0/F0;->t:I

    invoke-virtual {p3, v1}, Lv0/F0;->C(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p2, v1}, Lv0/c;->d(Ljava/lang/Object;)V

    move v4, p4

    :cond_7
    invoke-virtual {p3}, Lv0/F0;->O()V

    goto :goto_4

    :cond_8
    invoke-virtual {p3}, Lv0/F0;->K()I

    move-result v1

    add-int/2addr v4, v1

    goto :goto_4

    :cond_9
    if-ne v1, p1, :cond_a

    goto :goto_5

    :cond_a
    invoke-static {v2}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_5
    iput v4, p5, LD0/h;->a:I

    return-void
.end method
