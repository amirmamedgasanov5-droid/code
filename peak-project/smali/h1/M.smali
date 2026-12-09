.class public final Lh1/M;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    iput p4, p0, Lh1/M;->I:I

    iput-object p1, p0, Lh1/M;->K:Ljava/lang/Object;

    iput-object p2, p0, Lh1/M;->L:Ljava/lang/Object;

    iput p3, p0, Lh1/M;->J:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lh1/M;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, Lh1/M;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lh1/M;->L:Ljava/lang/Object;

    check-cast v0, LD0/g;

    iget-object v1, p0, Lh1/M;->K:Ljava/lang/Object;

    check-cast v1, LE0/i;

    invoke-static {v1, v0, p1, p2}, LP3/m5;->b(LE0/i;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, Lh1/M;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lh1/M;->K:Ljava/lang/Object;

    check-cast v0, LF0/v;

    iget-object v1, p0, Lh1/M;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, p1, p2}, LP3/l5;->b(LF0/v;Ljava/util/List;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget p2, p0, Lh1/M;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lh1/M;->K:Ljava/lang/Object;

    check-cast v0, Lh1/v;

    iget-object v1, p0, Lh1/M;->L:Ljava/lang/Object;

    check-cast v1, LD0/g;

    invoke-static {v0, v1, p1, p2}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->a(Lh1/v;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
