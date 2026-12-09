.class public final Lh1/I0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lo1/j;

.field public final b:LO/z;


# direct methods
.method public constructor <init>(Lo1/o;LO/m;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lo1/o;->d:Lo1/j;

    iput-object v0, p0, Lh1/I0;->a:Lo1/j;

    new-instance v0, LO/z;

    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-static {p1, v1, v2}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v0, v3}, LO/z;-><init>(I)V

    iput-object v0, p0, Lh1/I0;->b:LO/z;

    invoke-static {p1, v1, v2}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo1/o;

    iget v3, v2, Lo1/o;->g:I

    invoke-virtual {p2, v3}, LO/m;->a(I)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lh1/I0;->b:LO/z;

    iget v2, v2, Lo1/o;->g:I

    invoke-virtual {v3, v2}, LO/z;->a(I)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
