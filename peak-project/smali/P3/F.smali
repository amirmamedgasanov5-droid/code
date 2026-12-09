.class public final LP3/F;
.super LP3/t;
.source "SourceFile"


# instance fields
.field public final transient K:[Ljava/lang/Object;

.field public final transient L:I

.field public final transient M:I


# direct methods
.method public constructor <init>(I[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p2, p0, LP3/F;->K:[Ljava/lang/Object;

    iput p1, p0, LP3/F;->L:I

    const/4 p1, 0x1

    iput p1, p0, LP3/F;->M:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LP3/F;->M:I

    invoke-static {p1, v0}, LO3/w3;->a(II)V

    add-int/2addr p1, p1

    iget v0, p0, LP3/F;->L:I

    add-int/2addr p1, v0

    iget-object v0, p0, LP3/F;->K:[Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final size()I
    .locals 1

    iget v0, p0, LP3/F;->M:I

    return v0
.end method
