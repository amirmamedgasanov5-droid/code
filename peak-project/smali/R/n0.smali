.class public final LR/n0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LR/m;

.field public M:LR/h;

.field public N:LK4/c;

.field public O:Lkotlin/jvm/internal/u;

.field public synthetic P:Ljava/lang/Object;

.field public Q:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, LR/n0;->P:Ljava/lang/Object;

    iget p1, p0, LR/n0;->Q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LR/n0;->Q:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-object v5, p0

    invoke-static/range {v0 .. v5}, LR/d;->c(LR/m;LR/h;JLK4/c;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
