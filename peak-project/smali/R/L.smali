.class public final LR/L;
.super LG0/a;
.source "SourceFile"


# instance fields
.field public final J:Lv0/g0;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, LG0/a;-><init>(I)V

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LR/L;->J:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LR/L;->J:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final q(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LR/L;->J:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final r(LR/x0;)V
    .locals 0

    return-void
.end method

.method public final s()V
    .locals 0

    return-void
.end method
