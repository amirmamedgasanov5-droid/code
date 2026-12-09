.class public final LO3/b5;
.super LO3/Z4;
.source "SourceFile"


# static fields
.field public static final M:LO3/b5;


# instance fields
.field public final transient K:[Ljava/lang/Object;

.field public final transient L:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LO3/b5;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, LO3/b5;-><init>(I[Ljava/lang/Object;)V

    sput-object v0, LO3/b5;->M:LO3/b5;

    return-void
.end method

.method public constructor <init>(I[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p2, p0, LO3/b5;->K:[Ljava/lang/Object;

    iput p1, p0, LO3/b5;->L:I

    return-void
.end method


# virtual methods
.method public final b([Ljava/lang/Object;)I
    .locals 3

    iget-object v0, p0, LO3/b5;->K:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, LO3/b5;->L:I

    invoke-static {v0, v1, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return v2
.end method

.method public final c()I
    .locals 1

    iget v0, p0, LO3/b5;->L:I

    return v0
.end method

.method public final d()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final e()[Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LO3/b5;->K:[Ljava/lang/Object;

    return-object v0
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LO3/b5;->L:I

    invoke-static {p1, v0}, LO3/m3;->a(II)V

    iget-object v0, p0, LO3/b5;->K:[Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final size()I
    .locals 1

    iget v0, p0, LO3/b5;->L:I

    return v0
.end method
