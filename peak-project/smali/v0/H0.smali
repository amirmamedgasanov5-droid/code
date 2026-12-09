.class public final Lv0/H0;
.super LF0/F;
.source "SourceFile"


# instance fields
.field public c:I


# direct methods
.method public constructor <init>(IJ)V
    .locals 0

    invoke-direct {p0, p2, p3}, LF0/F;-><init>(J)V

    iput p1, p0, Lv0/H0;->c:I

    return-void
.end method


# virtual methods
.method public final a(LF0/F;)V
    .locals 1

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.SnapshotMutableIntStateImpl.IntStateStateRecord"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lv0/H0;

    iget p1, p1, Lv0/H0;->c:I

    iput p1, p0, Lv0/H0;->c:I

    return-void
.end method

.method public final b(J)LF0/F;
    .locals 2

    new-instance v0, Lv0/H0;

    iget v1, p0, Lv0/H0;->c:I

    invoke-direct {v0, v1, p1, p2}, Lv0/H0;-><init>(IJ)V

    return-object v0
.end method
