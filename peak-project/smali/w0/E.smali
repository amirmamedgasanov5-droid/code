.class public final Lw0/E;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/E;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/E;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/E;->c:Lw0/E;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 4

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/t;->c(I)I

    move-result p1

    iget p5, p3, Lv0/F0;->v:I

    iget-object v0, p3, Lv0/F0;->b:[I

    invoke-virtual {p3, p5}, Lv0/F0;->r(I)I

    move-result v1

    invoke-virtual {p3, v0, v1}, Lv0/F0;->M([II)I

    move-result v0

    iget-object v1, p3, Lv0/F0;->b:[I

    const/4 v2, 0x1

    add-int/2addr p5, v2

    invoke-virtual {p3, p5}, Lv0/F0;->r(I)I

    move-result p5

    invoke-virtual {p3, v1, p5}, Lv0/F0;->g([II)I

    move-result p5

    sub-int v1, p5, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_0
    if-ge v0, p5, :cond_2

    iget-object v1, p3, Lv0/F0;->c:[Ljava/lang/Object;

    invoke-virtual {p3, v0}, Lv0/F0;->h(I)I

    move-result v3

    aget-object v1, v1, v3

    instance-of v3, v1, Lv0/y0;

    if-eqz v3, :cond_0

    check-cast v1, Lv0/y0;

    invoke-virtual {p4, v1}, LD0/n;->e(Lv0/y0;)V

    goto :goto_1

    :cond_0
    instance-of v3, v1, Lv0/p0;

    if-eqz v3, :cond_1

    check-cast v1, Lv0/p0;

    invoke-virtual {v1}, Lv0/p0;->d()V

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    if-lez p1, :cond_3

    move p2, v2

    :cond_3
    const-string p4, "Check failed"

    if-nez p2, :cond_4

    invoke-static {p4}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_4
    iget p2, p3, Lv0/F0;->v:I

    iget-object p5, p3, Lv0/F0;->b:[I

    invoke-virtual {p3, p2}, Lv0/F0;->r(I)I

    move-result v0

    invoke-virtual {p3, p5, v0}, Lv0/F0;->M([II)I

    move-result p5

    iget-object v0, p3, Lv0/F0;->b:[I

    add-int/lit8 v1, p2, 0x1

    invoke-virtual {p3, v1}, Lv0/F0;->r(I)I

    move-result v1

    invoke-virtual {p3, v0, v1}, Lv0/F0;->g([II)I

    move-result v0

    sub-int/2addr v0, p1

    if-lt v0, p5, :cond_5

    goto :goto_2

    :cond_5
    invoke-static {p4}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_2
    invoke-virtual {p3, v0, p1, p2}, Lv0/F0;->I(III)V

    iget p2, p3, Lv0/F0;->i:I

    if-lt p2, p5, :cond_6

    sub-int/2addr p2, p1

    iput p2, p3, Lv0/F0;->i:I

    :cond_6
    return-void
.end method
