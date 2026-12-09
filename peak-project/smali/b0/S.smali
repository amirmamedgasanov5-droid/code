.class public final synthetic Lb0/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lb0/V;


# direct methods
.method public synthetic constructor <init>(Lb0/V;I)V
    .locals 0

    iput p2, p0, Lb0/S;->I:I

    iput-object p1, p0, Lb0/S;->J:Lb0/V;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lb0/S;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, p0, Lb0/S;->J:Lb0/V;

    iget-object v1, v0, Lb0/V;->W:LQ4/g;

    check-cast v1, LZ4/i;

    invoke-interface {v1}, LQ4/g;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/i;

    if-ltz p1, :cond_0

    invoke-virtual {v1}, La0/i;->c()I

    move-result v2

    if-ge p1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "Can\'t scroll to index "

    const-string v3, ", it is out of bounds [0, "

    invoke-static {v2, p1, v3}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, La0/i;->c()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LX/a;->a(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v0}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    new-instance v2, Lb0/U;

    const/4 v3, 0x0

    invoke-direct {v2, v0, p1, v3}, Lb0/U;-><init>(Lb0/V;ILB4/d;)V

    const/4 p1, 0x3

    invoke-static {v1, v3, v3, v2, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_0
    iget-object v0, p0, Lb0/S;->J:Lb0/V;

    iget-object v0, v0, Lb0/V;->W:LQ4/g;

    check-cast v0, LZ4/i;

    invoke-interface {v0}, LQ4/g;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/i;

    invoke-virtual {v0}, La0/i;->c()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    invoke-virtual {v0, v2}, La0/i;->d(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, -0x1

    :goto_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
