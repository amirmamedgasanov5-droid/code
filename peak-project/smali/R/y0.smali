.class public final synthetic LR/y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    iput p7, p0, LR/y0;->I:I

    iput-object p1, p0, LR/y0;->K:Ljava/lang/Object;

    iput-object p2, p0, LR/y0;->L:Ljava/lang/Object;

    iput-object p3, p0, LR/y0;->M:Ljava/lang/Object;

    iput-object p4, p0, LR/y0;->N:Ljava/lang/Object;

    iput-object p5, p0, LR/y0;->O:Ljava/lang/Object;

    iput p6, p0, LR/y0;->J:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, LR/y0;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LR/y0;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object p1, p0, LR/y0;->L:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LD0/g;

    iget-object p1, p0, LR/y0;->N:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LK4/c;

    iget-object p1, p0, LR/y0;->O:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, LH0/q;

    iget-object p1, p0, LR/y0;->K:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LN2/a;

    iget-object p1, p0, LR/y0;->M:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/a;

    invoke-static/range {v1 .. v7}, LX2/r;->h(LN2/a;LD0/g;LK4/a;LK4/c;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LR/y0;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LR/y0;->K:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    iget-object p1, p0, LR/y0;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    iget-object p1, p0, LR/y0;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LK4/c;

    iget-object p1, p0, LR/y0;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/c;

    iget-object p1, p0, LR/y0;->O:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LK4/a;

    invoke-static/range {v0 .. v6}, LR2/q;->b(Ljava/lang/String;Ljava/lang/String;LK4/c;LK4/c;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LR/y0;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LR/y0;->K:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LR/x0;

    iget-object p1, p0, LR/y0;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Ljava/lang/Comparable;

    iget-object p1, p0, LR/y0;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Ljava/lang/Comparable;

    iget-object p1, p0, LR/y0;->O:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LR/z;

    iget-object p1, p0, LR/y0;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LR/u0;

    invoke-static/range {v0 .. v6}, LR/C0;->a(LR/x0;LR/u0;Ljava/lang/Comparable;Ljava/lang/Comparable;LR/z;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
