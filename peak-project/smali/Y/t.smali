.class public final synthetic LY/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:[Le1/X;

.field public final synthetic J:LY/u;

.field public final synthetic K:I

.field public final synthetic L:Le1/N;

.field public final synthetic M:[I


# direct methods
.method public synthetic constructor <init>([Le1/X;LY/u;ILe1/N;[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY/t;->I:[Le1/X;

    iput-object p2, p0, LY/t;->J:LY/u;

    iput p3, p0, LY/t;->K:I

    iput-object p4, p0, LY/t;->L:Le1/N;

    iput-object p5, p0, LY/t;->M:[I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    check-cast p1, Le1/W;

    iget-object v0, p0, LY/t;->I:[Le1/X;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v5, v0, v3

    add-int/lit8 v6, v4, 0x1

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v5}, Le1/X;->U()Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, LY/f0;

    const/4 v9, 0x0

    if-eqz v8, :cond_0

    check-cast v7, LY/f0;

    goto :goto_1

    :cond_0
    move-object v7, v9

    :goto_1
    iget-object v8, p0, LY/t;->L:Le1/N;

    invoke-interface {v8}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v8

    iget-object v10, p0, LY/t;->J:LY/u;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v7, :cond_1

    iget-object v9, v7, LY/f0;->c:LY/w;

    :cond_1
    iget v7, p0, LY/t;->K:I

    if-eqz v9, :cond_2

    iget v10, v5, Le1/X;->I:I

    sub-int/2addr v7, v10

    invoke-virtual {v9, v7, v8}, LY/w;->a(ILD1/m;)I

    move-result v7

    goto :goto_2

    :cond_2
    iget v9, v5, Le1/X;->I:I

    sub-int/2addr v7, v9

    iget-object v9, v10, LY/u;->b:LH0/f;

    invoke-virtual {v9, v2, v7, v8}, LH0/f;->a(IILD1/m;)I

    move-result v7

    :goto_2
    iget-object v8, p0, LY/t;->M:[I

    aget v4, v8, v4

    invoke-static {p1, v5, v7, v4}, Le1/W;->B(Le1/W;Le1/X;II)V

    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_0

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
