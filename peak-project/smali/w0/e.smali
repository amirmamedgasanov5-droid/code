.class public final Lw0/e;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/e;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/e;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/e;->c:Lw0/e;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 3

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lv0/a;

    const/4 p5, 0x1

    invoke-virtual {p1, p5}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lv0/y0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lv0/y0;

    iget-object v1, p4, LD0/n;->d:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    invoke-virtual {v1, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object p4, p4, LD0/n;->g:Ljava/lang/Object;

    check-cast p4, LO/M;

    invoke-virtual {p4, v0}, LO/M;->a(Ljava/lang/Object;)Z

    :cond_0
    iget p4, p3, Lv0/F0;->n:I

    if-nez p4, :cond_1

    goto :goto_0

    :cond_1
    const-string p4, "Can only append a slot if not current inserting"

    invoke-static {p4}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_0
    iget p4, p3, Lv0/F0;->i:I

    iget v0, p3, Lv0/F0;->j:I

    invoke-virtual {p3, p2}, Lv0/F0;->c(Lv0/a;)I

    move-result p2

    iget-object v1, p3, Lv0/F0;->b:[I

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p3, v2}, Lv0/F0;->r(I)I

    move-result v2

    invoke-virtual {p3, v1, v2}, Lv0/F0;->g([II)I

    move-result v1

    iput v1, p3, Lv0/F0;->i:I

    iput v1, p3, Lv0/F0;->j:I

    invoke-virtual {p3, p5, p2}, Lv0/F0;->w(II)V

    if-lt p4, v1, :cond_2

    add-int/lit8 p4, p4, 0x1

    add-int/lit8 v0, v0, 0x1

    :cond_2
    iget-object p2, p3, Lv0/F0;->c:[Ljava/lang/Object;

    aput-object p1, p2, v1

    iput p4, p3, Lv0/F0;->i:I

    iput v0, p3, Lv0/F0;->j:I

    return-void
.end method
