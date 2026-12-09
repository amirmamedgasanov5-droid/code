.class public final synthetic LL2/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:LH0/q;

.field public final synthetic L:J

.field public final synthetic M:I

.field public final synthetic N:I

.field public final synthetic O:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LT0/b;Ljava/lang/String;LH0/q;JII)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LL2/k;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/k;->O:Ljava/lang/Object;

    iput-object p2, p0, LL2/k;->J:Ljava/lang/String;

    iput-object p3, p0, LL2/k;->K:LH0/q;

    iput-wide p4, p0, LL2/k;->L:J

    iput p6, p0, LL2/k;->M:I

    iput p7, p0, LL2/k;->N:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;LH0/q;JII)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LL2/k;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/k;->J:Ljava/lang/String;

    iput-object p2, p0, LL2/k;->O:Ljava/lang/Object;

    iput-object p3, p0, LL2/k;->K:LH0/q;

    iput-wide p4, p0, LL2/k;->L:J

    iput p6, p0, LL2/k;->M:I

    iput p7, p0, LL2/k;->N:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LL2/k;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LL2/k;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object v1, p0, LL2/k;->J:Ljava/lang/String;

    iget-wide v4, p0, LL2/k;->L:J

    iget v8, p0, LL2/k;->N:I

    iget-object p1, p0, LL2/k;->O:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, LL2/k;->K:LH0/q;

    invoke-static/range {v1 .. v8}, LP2/i0;->e(Ljava/lang/String;Ljava/lang/String;LH0/q;JLv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LL2/k;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-wide v3, p0, LL2/k;->L:J

    iget v7, p0, LL2/k;->N:I

    iget-object p1, p0, LL2/k;->O:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LT0/b;

    iget-object v1, p0, LL2/k;->J:Ljava/lang/String;

    iget-object v2, p0, LL2/k;->K:LH0/q;

    invoke-static/range {v0 .. v7}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
