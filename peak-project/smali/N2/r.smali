.class public final synthetic LN2/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lx4/c;


# direct methods
.method public synthetic constructor <init>(FLY2/i;LY2/g;LX2/U;LK4/a;I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LN2/r;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LN2/r;->J:F

    iput-object p2, p0, LN2/r;->L:Ljava/lang/Object;

    iput-object p3, p0, LN2/r;->M:Ljava/lang/Object;

    iput-object p4, p0, LN2/r;->N:Ljava/lang/Object;

    iput-object p5, p0, LN2/r;->O:Lx4/c;

    iput p6, p0, LN2/r;->K:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;I)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LN2/r;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LN2/r;->L:Ljava/lang/Object;

    iput p2, p0, LN2/r;->J:F

    iput-object p3, p0, LN2/r;->N:Ljava/lang/Object;

    iput-object p4, p0, LN2/r;->M:Ljava/lang/Object;

    iput-object p5, p0, LN2/r;->O:Lx4/c;

    iput p6, p0, LN2/r;->K:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, LN2/r;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LN2/r;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object p1, p0, LN2/r;->L:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LY2/i;

    iget-object p1, p0, LN2/r;->M:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LY2/g;

    iget-object p1, p0, LN2/r;->N:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LX2/U;

    iget-object p1, p0, LN2/r;->O:Lx4/c;

    move-object v5, p1

    check-cast v5, LK4/a;

    iget v1, p0, LN2/r;->J:F

    invoke-static/range {v1 .. v7}, LX2/r1;->a(FLY2/i;LY2/g;LX2/U;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LN2/r;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LN2/r;->L:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    iget v1, p0, LN2/r;->J:F

    iget-object p1, p0, LN2/r;->N:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LP4/a;

    iget-object p1, p0, LN2/r;->M:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    iget-object p1, p0, LN2/r;->O:Lx4/c;

    move-object v4, p1

    check-cast v4, LK4/c;

    invoke-static/range {v0 .. v6}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
