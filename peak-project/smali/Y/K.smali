.class public final synthetic LY/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:[I

.field public final synthetic J:I

.field public final synthetic K:I

.field public final synthetic L:I

.field public final synthetic M:[Le1/X;

.field public final synthetic N:LY/L;

.field public final synthetic O:I

.field public final synthetic P:LD1/m;

.field public final synthetic Q:[I


# direct methods
.method public synthetic constructor <init>([IIII[Le1/X;LY/L;ILD1/m;[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY/K;->I:[I

    iput p2, p0, LY/K;->J:I

    iput p3, p0, LY/K;->K:I

    iput p4, p0, LY/K;->L:I

    iput-object p5, p0, LY/K;->M:[Le1/X;

    iput-object p6, p0, LY/K;->N:LY/L;

    iput p7, p0, LY/K;->O:I

    iput-object p8, p0, LY/K;->P:LD1/m;

    iput-object p9, p0, LY/K;->Q:[I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    check-cast p1, Le1/W;

    iget-object v0, p0, LY/K;->I:[I

    if-eqz v0, :cond_0

    iget v1, p0, LY/K;->J:I

    aget v0, v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v1, p0, LY/K;->K:I

    move v2, v1

    :goto_1
    iget v3, p0, LY/K;->L:I

    if-ge v2, v3, :cond_4

    iget-object v3, p0, LY/K;->M:[Le1/X;

    aget-object v3, v3, v2

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v4, p0, LY/K;->N:LY/L;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Le1/X;->U()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, LY/f0;

    if-eqz v6, :cond_1

    check-cast v5, LY/f0;

    goto :goto_2

    :cond_1
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_2

    iget-object v5, v5, LY/f0;->c:LY/w;

    if-nez v5, :cond_3

    :cond_2
    iget-object v5, v4, LY/L;->d:LY/w;

    :cond_3
    invoke-virtual {v3}, Le1/X;->C0()I

    move-result v4

    iget v6, p0, LY/K;->O:I

    sub-int/2addr v6, v4

    iget-object v4, p0, LY/K;->P:LD1/m;

    invoke-virtual {v5, v6, v4}, LY/w;->a(ILD1/m;)I

    move-result v4

    add-int/2addr v4, v0

    iget-object v5, p0, LY/K;->Q:[I

    sub-int v6, v2, v1

    aget v5, v5, v6

    invoke-static {p1, v3, v5, v4}, Le1/W;->B(Le1/W;Le1/X;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
