.class public final synthetic LX2/T0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:J

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;JLK4/a;I)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LX2/T0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/T0;->L:Ljava/lang/Object;

    iput-wide p2, p0, LX2/T0;->J:J

    iput-object p4, p0, LX2/T0;->M:Ljava/lang/Object;

    iput p5, p0, LX2/T0;->K:I

    return-void
.end method

.method public synthetic constructor <init>(Lq0/j;LH0/q;JI)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LX2/T0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/T0;->L:Ljava/lang/Object;

    iput-object p2, p0, LX2/T0;->M:Ljava/lang/Object;

    iput-wide p3, p0, LX2/T0;->J:J

    iput p5, p0, LX2/T0;->K:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LX2/T0;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LX2/T0;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LX2/T0;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LH0/q;

    iget-wide v3, p0, LX2/T0;->J:J

    iget-object p1, p0, LX2/T0;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lq0/j;

    invoke-static/range {v1 .. v6}, Lf0/e;->a(Lq0/j;LH0/q;JLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LX2/T0;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object p1, p0, LX2/T0;->L:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    iget-wide v1, p0, LX2/T0;->J:J

    iget-object p1, p0, LX2/T0;->M:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/a;

    invoke-static/range {v0 .. v5}, LX2/r1;->c(Ljava/lang/String;JLK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
