.class public final Lv0/I0;
.super LF0/F;
.source "SourceFile"


# instance fields
.field public c:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 0

    invoke-direct {p0, p1, p2}, LF0/F;-><init>(J)V

    iput-wide p3, p0, Lv0/I0;->c:J

    return-void
.end method


# virtual methods
.method public final a(LF0/F;)V
    .locals 2

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.SnapshotMutableLongStateImpl.LongStateStateRecord"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lv0/I0;

    iget-wide v0, p1, Lv0/I0;->c:J

    iput-wide v0, p0, Lv0/I0;->c:J

    return-void
.end method

.method public final b(J)LF0/F;
    .locals 3

    new-instance v0, Lv0/I0;

    iget-wide v1, p0, Lv0/I0;->c:J

    invoke-direct {v0, p1, p2, v1, v2}, Lv0/I0;-><init>(JJ)V

    return-object v0
.end method
