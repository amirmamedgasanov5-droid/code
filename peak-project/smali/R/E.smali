.class public final LR/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR/l;


# instance fields
.field public final a:LR/D0;

.field public final b:LR/T;

.field public final c:J


# direct methods
.method public constructor <init>(LR/D0;LR/T;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/E;->a:LR/D0;

    iput-object p2, p0, LR/E;->b:LR/T;

    iput-wide p3, p0, LR/E;->c:J

    return-void
.end method


# virtual methods
.method public final a(LR/E0;)LR/G0;
    .locals 4

    new-instance p1, LR/L0;

    iget-object v0, p0, LR/E;->a:LR/D0;

    new-instance v1, LR/M0;

    iget v2, v0, LR/D0;->b:I

    iget-object v3, v0, LR/D0;->c:LR/x;

    iget v0, v0, LR/D0;->a:I

    invoke-direct {v1, v0, v2, v3}, LR/M0;-><init>(IILR/x;)V

    iget-wide v2, p0, LR/E;->c:J

    iget-object v0, p0, LR/E;->b:LR/T;

    invoke-direct {p1, v1, v0, v2, v3}, LR/L0;-><init>(LR/I0;LR/T;J)V

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 6

    instance-of v0, p1, LR/E;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, LR/E;

    iget-object v0, p1, LR/E;->a:LR/D0;

    iget-object v2, p0, LR/E;->a:LR/D0;

    invoke-virtual {v0, v2}, LR/D0;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, LR/E;->b:LR/T;

    iget-object v2, p0, LR/E;->b:LR/T;

    if-ne v0, v2, :cond_0

    iget-wide v2, p0, LR/E;->c:J

    iget-wide v4, p1, LR/E;->c:J

    cmp-long p1, v4, v2

    if-nez p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, LR/E;->a:LR/D0;

    invoke-virtual {v0}, LR/D0;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, LR/E;->b:LR/T;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, LR/E;->c:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    add-int/2addr v0, v1

    return v0
.end method
