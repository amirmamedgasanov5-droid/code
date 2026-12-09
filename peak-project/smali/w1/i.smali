.class public final Lw1/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lw1/g;


# virtual methods
.method public final a(Lw1/h;)V
    .locals 1

    const/4 v0, -0x1

    iput v0, p1, Lw1/h;->d:I

    iput v0, p1, Lw1/h;->e:I

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    instance-of p1, p1, Lw1/i;

    return p1
.end method

.method public final hashCode()I
    .locals 1

    const-class v0, Lw1/i;

    invoke-static {v0}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/jvm/internal/e;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "FinishComposingTextCommand()"

    return-object v0
.end method
