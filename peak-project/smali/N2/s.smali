.class public final synthetic LN2/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Z

.field public final synthetic L:I

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZLx4/c;II)V
    .locals 0

    .line 1
    iput p5, p0, LN2/s;->I:I

    iput-object p1, p0, LN2/s;->J:Ljava/lang/Object;

    iput-boolean p2, p0, LN2/s;->K:Z

    iput-object p3, p0, LN2/s;->M:Ljava/lang/Object;

    iput p4, p0, LN2/s;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ZLC1/j;Lq0/Z;I)V
    .locals 1

    .line 2
    const/4 v0, 0x2

    iput v0, p0, LN2/s;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LN2/s;->K:Z

    iput-object p2, p0, LN2/s;->J:Ljava/lang/Object;

    iput-object p3, p0, LN2/s;->M:Ljava/lang/Object;

    iput p4, p0, LN2/s;->L:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LN2/s;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LN2/s;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LN2/s;->J:Ljava/lang/Object;

    check-cast v0, LC1/j;

    iget-object v1, p0, LN2/s;->M:Ljava/lang/Object;

    check-cast v1, Lq0/Z;

    iget-boolean v2, p0, LN2/s;->K:Z

    invoke-static {v2, v0, v1, p1, p2}, LP3/q0;->a(ZLC1/j;Lq0/Z;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LN2/s;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LN2/s;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-boolean v1, p0, LN2/s;->K:Z

    iget-object v2, p0, LN2/s;->M:Ljava/lang/Object;

    check-cast v2, LK4/a;

    invoke-static {v0, v1, v2, p1, p2}, LX2/u1;->b(Ljava/lang/String;ZLK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LN2/s;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LN2/s;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-boolean v1, p0, LN2/s;->K:Z

    iget-object v2, p0, LN2/s;->M:Ljava/lang/Object;

    check-cast v2, LK4/c;

    invoke-static {v0, v1, v2, p1, p2}, LN2/u;->d(Ljava/lang/String;ZLK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
