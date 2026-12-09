.class public final LP3/C;
.super LP3/t;
.source "SourceFile"


# instance fields
.field public final synthetic K:LP3/D;


# direct methods
.method public constructor <init>(LP3/D;)V
    .locals 0

    iput-object p1, p0, LP3/C;->K:LP3/D;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge synthetic get(I)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LP3/C;->K:LP3/D;

    iget v1, v0, LP3/D;->M:I

    invoke-static {p1, v1}, LO3/w3;->a(II)V

    add-int/2addr p1, p1

    iget-object v0, v0, LP3/D;->L:[Ljava/lang/Object;

    aget-object v1, v0, p1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v0, p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/AbstractMap$SimpleImmutableEntry;

    invoke-direct {v0, v1, p1}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public final size()I
    .locals 1

    iget-object v0, p0, LP3/C;->K:LP3/D;

    iget v0, v0, LP3/D;->M:I

    return v0
.end method
