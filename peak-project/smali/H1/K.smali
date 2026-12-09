.class public final LH1/K;
.super LH1/L;
.source "SourceFile"


# virtual methods
.method public final a(LH1/J;II)V
    .locals 2

    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    filled-new-array {v0}, [Landroid/graphics/Rect;

    move-result-object p2

    invoke-static {p2}, LP3/v5;->f([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-static {p1, p2}, LA3/a;->d(LH1/J;Ljava/util/ArrayList;)V

    return-void
.end method
