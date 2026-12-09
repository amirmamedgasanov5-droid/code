.class public final Lk/C;
.super LC/f;
.source "SourceFile"


# instance fields
.field public final synthetic K:Lk/D;


# direct methods
.method public constructor <init>(Lk/D;)V
    .locals 1

    iput-object p1, p0, Lk/C;->K:Lk/D;

    const/16 v0, 0x18

    invoke-direct {p0, v0, p1}, LC/f;-><init>(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final d(I)V
    .locals 1

    iget-object v0, p0, Lk/C;->K:Lk/D;

    invoke-static {v0, p1}, Lk/D;->e(Lk/D;I)V

    return-void
.end method

.method public final e(I)V
    .locals 1

    iget-object v0, p0, Lk/C;->K:Lk/D;

    invoke-static {v0, p1}, Lk/D;->d(Lk/D;I)V

    return-void
.end method
