.class public final LM3/f;
.super LM3/e;
.source "SourceFile"


# instance fields
.field public final I:LI3/y;


# direct methods
.method public constructor <init>(LI3/y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM3/f;->I:LI3/y;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LM3/f;->I:LI3/y;

    return-object v0
.end method

.method public final b()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, LM3/f;

    if-eqz v0, :cond_0

    check-cast p1, LM3/f;

    iget-object v0, p0, LM3/f;->I:LI3/y;

    iget-object p1, p1, LM3/f;->I:LI3/y;

    invoke-virtual {v0, p1}, LI3/y;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .locals 2

    iget-object v0, p0, LM3/f;->I:LI3/y;

    invoke-virtual {v0}, LI3/y;->hashCode()I

    move-result v0

    const v1, 0x598df91c

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, LM3/f;->I:LI3/y;

    invoke-virtual {v0}, LI3/y;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Optional.of("

    const-string v2, ")"

    invoke-static {v1, v0, v2}, LA/f;->B(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
