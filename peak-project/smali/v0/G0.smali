.class public final Lv0/G0;
.super LF0/F;
.source "SourceFile"


# instance fields
.field public c:F


# direct methods
.method public constructor <init>(JF)V
    .locals 0

    invoke-direct {p0, p1, p2}, LF0/F;-><init>(J)V

    iput p3, p0, Lv0/G0;->c:F

    return-void
.end method


# virtual methods
.method public final a(LF0/F;)V
    .locals 1

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.SnapshotMutableFloatStateImpl.FloatStateStateRecord"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lv0/G0;

    iget p1, p1, Lv0/G0;->c:F

    iput p1, p0, Lv0/G0;->c:F

    return-void
.end method

.method public final b(J)LF0/F;
    .locals 2

    new-instance v0, Lv0/G0;

    iget v1, p0, Lv0/G0;->c:F

    invoke-direct {v0, p1, p2, v1}, Lv0/G0;-><init>(JF)V

    return-object v0
.end method
