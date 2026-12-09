.class public final Lz4/c;
.super Lj2/c;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements LL4/a;


# instance fields
.field public final synthetic M:I


# direct methods
.method public constructor <init>(Lz4/e;I)V
    .locals 0

    iput p2, p0, Lz4/c;->M:I

    const-string p2, "map"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj2/c;->L:Ljava/lang/Object;

    const/4 p2, -0x1

    iput p2, p0, Lj2/c;->J:I

    iget p1, p1, Lz4/e;->P:I

    iput p1, p0, Lj2/c;->K:I

    invoke-virtual {p0}, Lj2/c;->c()V

    return-void
.end method


# virtual methods
.method public final next()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lz4/c;->M:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lj2/c;->b()V

    iget v0, p0, Lj2/c;->I:I

    iget-object v1, p0, Lj2/c;->L:Ljava/lang/Object;

    check-cast v1, Lz4/e;

    iget v2, v1, Lz4/e;->N:I

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lj2/c;->I:I

    iput v0, p0, Lj2/c;->J:I

    iget-object v0, v1, Lz4/e;->J:[Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v1, p0, Lj2/c;->J:I

    aget-object v0, v0, v1

    invoke-virtual {p0}, Lj2/c;->c()V

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_0
    invoke-virtual {p0}, Lj2/c;->b()V

    iget v0, p0, Lj2/c;->I:I

    iget-object v1, p0, Lj2/c;->L:Ljava/lang/Object;

    check-cast v1, Lz4/e;

    iget v2, v1, Lz4/e;->N:I

    if-ge v0, v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lj2/c;->I:I

    iput v0, p0, Lj2/c;->J:I

    iget-object v1, v1, Lz4/e;->I:[Ljava/lang/Object;

    aget-object v0, v1, v0

    invoke-virtual {p0}, Lj2/c;->c()V

    return-object v0

    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_1
    invoke-virtual {p0}, Lj2/c;->b()V

    iget v0, p0, Lj2/c;->I:I

    iget-object v1, p0, Lj2/c;->L:Ljava/lang/Object;

    check-cast v1, Lz4/e;

    iget v2, v1, Lz4/e;->N:I

    if-ge v0, v2, :cond_2

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lj2/c;->I:I

    iput v0, p0, Lj2/c;->J:I

    new-instance v2, Lz4/d;

    invoke-direct {v2, v1, v0}, Lz4/d;-><init>(Lz4/e;I)V

    invoke-virtual {p0}, Lj2/c;->c()V

    return-object v2

    :cond_2
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
