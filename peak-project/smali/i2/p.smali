.class public final Li2/p;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public final b:Li2/s;

.field public c:Li2/s;

.field public d:Li2/s;

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>(Li2/s;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Li2/p;->a:I

    iput-object p1, p0, Li2/p;->b:Li2/s;

    iput-object p1, p0, Li2/p;->c:Li2/s;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Li2/p;->a:I

    iget-object v0, p0, Li2/p;->b:Li2/s;

    iput-object v0, p0, Li2/p;->c:Li2/s;

    const/4 v0, 0x0

    iput v0, p0, Li2/p;->f:I

    return-void
.end method

.method public final b()Z
    .locals 4

    iget-object v0, p0, Li2/p;->c:Li2/s;

    iget-object v0, v0, Li2/s;->b:Li2/v;

    invoke-virtual {v0}, Li2/v;->c()Lj2/a;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lj2/c;->a(I)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v3, v0, Lj2/c;->L:Ljava/lang/Object;

    check-cast v3, Ljava/nio/ByteBuffer;

    iget v0, v0, Lj2/c;->I:I

    add-int/2addr v1, v0

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-eqz v0, :cond_0

    return v2

    :cond_0
    iget v0, p0, Li2/p;->e:I

    const v1, 0xfe0f

    if-ne v0, v1, :cond_1

    return v2

    :cond_1
    const/4 v0, 0x0

    return v0
.end method
