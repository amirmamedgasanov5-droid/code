.class public final LO3/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/g;


# instance fields
.field public final synthetic a:I

.field public b:Z

.field public c:Z

.field public d:LZ3/c;

.field public final e:LZ3/e;


# direct methods
.method public synthetic constructor <init>(LZ3/e;I)V
    .locals 0

    iput p2, p0, LO3/i;->a:I

    const/4 p2, 0x0

    iput-boolean p2, p0, LO3/i;->b:Z

    iput-boolean p2, p0, LO3/i;->c:Z

    iput-object p1, p0, LO3/i;->e:LZ3/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)LZ3/g;
    .locals 3

    iget v0, p0, LO3/i;->a:I

    packed-switch v0, :pswitch_data_0

    iget-boolean v0, p0, LO3/i;->b:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, LO3/i;->b:Z

    iget-object v0, p0, LO3/i;->d:LZ3/c;

    iget-boolean v1, p0, LO3/i;->c:Z

    iget-object v2, p0, LO3/i;->e:LZ3/e;

    check-cast v2, LP3/N;

    invoke-virtual {v2, v0, p1, v1}, LP3/N;->a(LZ3/c;Ljava/lang/Object;Z)V

    return-object p0

    :cond_0
    new-instance p1, LZ3/b;

    const-string v0, "Cannot encode a second value in the ValueEncoderContext"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    iget-boolean v0, p0, LO3/i;->b:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, LO3/i;->b:Z

    iget-object v0, p0, LO3/i;->d:LZ3/c;

    iget-boolean v1, p0, LO3/i;->c:Z

    iget-object v2, p0, LO3/i;->e:LZ3/e;

    check-cast v2, LO3/g;

    invoke-virtual {v2, v0, p1, v1}, LO3/g;->a(LZ3/c;Ljava/lang/Object;Z)V

    return-object p0

    :cond_1
    new-instance p1, LZ3/b;

    const-string v0, "Cannot encode a second value in the ValueEncoderContext"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Z)LZ3/g;
    .locals 3

    iget v0, p0, LO3/i;->a:I

    packed-switch v0, :pswitch_data_0

    iget-boolean v0, p0, LO3/i;->b:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, LO3/i;->b:Z

    iget-object v0, p0, LO3/i;->d:LZ3/c;

    iget-boolean v1, p0, LO3/i;->c:Z

    iget-object v2, p0, LO3/i;->e:LZ3/e;

    check-cast v2, LP3/N;

    invoke-virtual {v2, v0, p1, v1}, LP3/N;->b(LZ3/c;IZ)V

    return-object p0

    :cond_0
    new-instance p1, LZ3/b;

    const-string v0, "Cannot encode a second value in the ValueEncoderContext"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    iget-boolean v0, p0, LO3/i;->b:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, LO3/i;->b:Z

    iget-object v0, p0, LO3/i;->d:LZ3/c;

    iget-boolean v1, p0, LO3/i;->c:Z

    iget-object v2, p0, LO3/i;->e:LZ3/e;

    check-cast v2, LO3/g;

    invoke-virtual {v2, v0, p1, v1}, LO3/g;->b(LZ3/c;IZ)V

    return-object p0

    :cond_1
    new-instance p1, LZ3/b;

    const-string v0, "Cannot encode a second value in the ValueEncoderContext"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
