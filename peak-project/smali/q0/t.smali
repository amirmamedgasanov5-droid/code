.class public final Lq0/t;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 1
    const/4 v0, 0x2

    iput v0, p0, Lq0/t;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIILr1/J;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lq0/t;->a:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput p1, p0, Lq0/t;->b:I

    .line 5
    iput p2, p0, Lq0/t;->c:I

    .line 6
    iput p3, p0, Lq0/t;->d:I

    .line 7
    iput-object p4, p0, Lq0/t;->e:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lw0/L;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lq0/t;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/t;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(I)Lq0/v;
    .locals 4

    new-instance v0, Lq0/v;

    iget-object v1, p0, Lq0/t;->e:Ljava/lang/Object;

    check-cast v1, Lr1/J;

    invoke-static {v1, p1}, LP3/n0;->a(Lr1/J;I)LC1/j;

    move-result-object v1

    const-wide/16 v2, 0x1

    invoke-direct {v0, v1, p1, v2, v3}, Lq0/v;-><init>(LC1/j;IJ)V

    return-object v0
.end method

.method public b()I
    .locals 2

    iget v0, p0, Lq0/t;->d:I

    iget v1, p0, Lq0/t;->c:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public c(I)I
    .locals 2

    iget-object v0, p0, Lq0/t;->e:Ljava/lang/Object;

    check-cast v0, Lw0/L;

    iget-object v0, v0, Lw0/L;->c:[I

    iget v1, p0, Lq0/t;->c:I

    add-int/2addr v1, p1

    aget p1, v0, v1

    return p1
.end method

.method public d(I)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lq0/t;->e:Ljava/lang/Object;

    check-cast v0, Lw0/L;

    iget-object v0, v0, Lw0/L;->e:[Ljava/lang/Object;

    iget v1, p0, Lq0/t;->d:I

    add-int/2addr v1, p1

    aget-object p1, v0, v1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lq0/t;->a:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_1
    const-string v0, ""

    return-object v0

    :pswitch_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SelectionInfo(id=1, range=("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lq0/t;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x2d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lq0/t;->e:Ljava/lang/Object;

    check-cast v3, Lr1/J;

    invoke-static {v3, v1}, LP3/n0;->a(Lr1/J;I)LC1/j;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lq0/t;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v3, v1}, LP3/n0;->a(Lr1/J;I)LC1/j;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "), prevOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lq0/t;->d:I

    const/16 v2, 0x29

    invoke-static {v0, v1, v2}, LA/f;->n(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
