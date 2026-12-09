.class public final LO3/f5;
.super LO3/Z4;
.source "SourceFile"


# instance fields
.field public final transient K:[Ljava/lang/Object;

.field public final transient L:I

.field public final transient M:I


# direct methods
.method public constructor <init>(I[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p2, p0, LO3/f5;->K:[Ljava/lang/Object;

    iput p1, p0, LO3/f5;->L:I

    const/4 p1, 0x1

    iput p1, p0, LO3/f5;->M:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LO3/f5;->M:I

    invoke-static {p1, v0}, LO3/m3;->a(II)V

    add-int/2addr p1, p1

    iget v0, p0, LO3/f5;->L:I

    add-int/2addr p1, v0

    iget-object v0, p0, LO3/f5;->K:[Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final size()I
    .locals 1

    iget v0, p0, LO3/f5;->M:I

    return v0
.end method
