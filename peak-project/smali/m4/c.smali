.class public final Lm4/c;
.super Li4/e;
.source "SourceFile"


# instance fields
.field public final d:Ljava/util/AbstractList;


# direct methods
.method public constructor <init>(LP3/e8;)V
    .locals 6

    .line 1
    iget-object v1, p1, LP3/e8;->I:Ljava/lang/String;

    .line 2
    iget-object v3, p1, LP3/e8;->K:Ljava/util/ArrayList;

    iget-object v4, p1, LP3/e8;->L:Ljava/lang/String;

    iget-object v2, p1, LP3/e8;->J:Landroid/graphics/Rect;

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Li4/e;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Landroid/graphics/Matrix;)V

    .line 3
    new-instance v0, LN3/v;

    const/16 v1, 0x10

    .line 4
    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    .line 5
    iget-object p1, p1, LP3/e8;->M:Ljava/util/ArrayList;

    invoke-static {p1, v0}, LO3/s3;->a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;

    move-result-object p1

    iput-object p1, p0, Lm4/c;->d:Ljava/util/AbstractList;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Ljava/util/AbstractList;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 6
    invoke-direct/range {v0 .. v5}, Li4/e;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Landroid/graphics/Matrix;)V

    iput-object p5, p0, Lm4/c;->d:Ljava/util/AbstractList;

    return-void
.end method
