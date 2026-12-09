.class public final synthetic LS2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:LK4/c;

.field public final synthetic L:I

.field public final synthetic M:I

.field public final synthetic N:I

.field public final synthetic O:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;I[IILK4/c;I)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LS2/e;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS2/e;->J:Ljava/lang/String;

    iput p2, p0, LS2/e;->L:I

    iput-object p3, p0, LS2/e;->O:Ljava/io/Serializable;

    iput p4, p0, LS2/e;->M:I

    iput-object p5, p0, LS2/e;->K:LK4/c;

    iput p6, p0, LS2/e;->N:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;LK4/c;Ljava/lang/String;III)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LS2/e;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS2/e;->J:Ljava/lang/String;

    iput-object p2, p0, LS2/e;->K:LK4/c;

    iput-object p3, p0, LS2/e;->O:Ljava/io/Serializable;

    iput p4, p0, LS2/e;->L:I

    iput p5, p0, LS2/e;->M:I

    iput p6, p0, LS2/e;->N:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, LS2/e;->I:I

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LS2/e;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LS2/e;->O:Ljava/io/Serializable;

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    iget v4, p0, LS2/e;->L:I

    iget v7, p0, LS2/e;->N:I

    iget-object v1, p0, LS2/e;->J:Ljava/lang/String;

    iget-object v2, p0, LS2/e;->K:LK4/c;

    invoke-static/range {v1 .. v7}, LV2/S0;->c(Ljava/lang/String;LK4/c;Ljava/lang/String;ILv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LS2/e;->N:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object v0, p0, LS2/e;->J:Ljava/lang/String;

    iget v1, p0, LS2/e;->L:I

    iget-object p1, p0, LS2/e;->O:Ljava/io/Serializable;

    move-object v2, p1

    check-cast v2, [I

    iget v3, p0, LS2/e;->M:I

    iget-object v4, p0, LS2/e;->K:LK4/c;

    invoke-static/range {v0 .. v6}, LS2/k;->d(Ljava/lang/String;I[IILK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
