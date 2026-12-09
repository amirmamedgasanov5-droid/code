.class public final LY/X;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/v0;


# instance fields
.field public W:F

.field public X:Z


# virtual methods
.method public final G0(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    instance-of v0, p1, LY/f0;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, LY/f0;

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_1

    new-instance p1, LY/f0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p1, LY/f0;->a:F

    const/4 v0, 0x1

    iput-boolean v0, p1, LY/f0;->b:Z

    iput-object v1, p1, LY/f0;->c:LY/w;

    :cond_1
    iget v0, p0, LY/X;->W:F

    iput v0, p1, LY/f0;->a:F

    iget-boolean v0, p0, LY/X;->X:Z

    iput-boolean v0, p1, LY/f0;->b:Z

    return-object p1
.end method
