.class public final Lv0/J0;
.super LF0/F;
.source "SourceFile"


# instance fields
.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(JLjava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1, p2}, LF0/F;-><init>(J)V

    iput-object p3, p0, Lv0/J0;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(LF0/F;)V
    .locals 1

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.SnapshotMutableStateImpl.StateStateRecord<T of androidx.compose.runtime.SnapshotMutableStateImpl.StateStateRecord>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lv0/J0;

    iget-object p1, p1, Lv0/J0;->c:Ljava/lang/Object;

    iput-object p1, p0, Lv0/J0;->c:Ljava/lang/Object;

    return-void
.end method

.method public final b(J)LF0/F;
    .locals 2

    new-instance p1, Lv0/J0;

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object p2

    invoke-virtual {p2}, LF0/h;->g()J

    move-result-wide v0

    iget-object p2, p0, Lv0/J0;->c:Ljava/lang/Object;

    invoke-direct {p1, v0, v1, p2}, Lv0/J0;-><init>(JLjava/lang/Object;)V

    return-object p1
.end method
