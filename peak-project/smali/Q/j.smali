.class public final LQ/j;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:[Le1/X;

.field public final synthetic J:LQ/k;

.field public final synthetic K:I

.field public final synthetic L:I


# direct methods
.method public constructor <init>([Le1/X;LQ/k;II)V
    .locals 0

    iput-object p1, p0, LQ/j;->I:[Le1/X;

    iput-object p2, p0, LQ/j;->J:LQ/k;

    iput p3, p0, LQ/j;->K:I

    iput p4, p0, LQ/j;->L:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    check-cast v1, Le1/W;

    iget-object v2, v0, LQ/j;->I:[Le1/X;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    if-eqz v5, :cond_0

    iget-object v6, v0, LQ/j;->J:LQ/k;

    iget-object v6, v6, LQ/k;->a:LQ/q;

    iget-object v7, v6, LQ/q;->b:LH0/d;

    iget v6, v5, Le1/X;->I:I

    iget v8, v5, Le1/X;->J:I

    int-to-long v9, v6

    const/16 v6, 0x20

    shl-long/2addr v9, v6

    int-to-long v11, v8

    const-wide v13, 0xffffffffL

    and-long/2addr v11, v13

    or-long v8, v9, v11

    iget v10, v0, LQ/j;->K:I

    int-to-long v10, v10

    shl-long/2addr v10, v6

    iget v12, v0, LQ/j;->L:I

    move-object/from16 p1, v7

    int-to-long v6, v12

    and-long/2addr v6, v13

    or-long/2addr v10, v6

    sget-object v12, LD1/m;->I:LD1/m;

    move-object/from16 v7, p1

    invoke-interface/range {v7 .. v12}, LH0/d;->a(JJLD1/m;)J

    move-result-wide v6

    const/16 v8, 0x20

    shr-long v8, v6, v8

    long-to-int v8, v8

    and-long/2addr v6, v13

    long-to-int v6, v6

    invoke-static {v1, v5, v8, v6}, Le1/W;->B(Le1/W;Le1/X;II)V

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
