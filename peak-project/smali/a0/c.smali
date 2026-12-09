.class public final La0/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lv0/d0;

.field public b:Lv0/d0;


# direct methods
.method public static a(La0/c;LH0/q;)LH0/q;
    .locals 12

    const/4 v0, 0x0

    const/high16 v1, 0x43c80000    # 400.0f

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v4

    const/4 v5, 0x1

    int-to-long v6, v5

    const/16 v8, 0x20

    shl-long v8, v6, v8

    const-wide v10, 0xffffffffL

    and-long/2addr v6, v10

    or-long/2addr v6, v8

    new-instance v8, LD1/j;

    invoke-direct {v8, v6, v7}, LD1/j;-><init>(J)V

    invoke-static {v0, v1, v8, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Landroidx/compose/foundation/lazy/layout/LazyLayoutAnimateItemElement;

    invoke-direct {p0, v4, v5, v0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutAnimateItemElement;-><init>(LR/z;LR/z;LR/z;)V

    invoke-interface {p1, p0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method
