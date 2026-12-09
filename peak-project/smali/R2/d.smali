.class public final synthetic LR2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:LK4/c;

.field public final synthetic L:LK4/a;

.field public final synthetic M:I


# direct methods
.method public synthetic constructor <init>(ILK4/c;LK4/a;II)V
    .locals 0

    iput p5, p0, LR2/d;->I:I

    iput p1, p0, LR2/d;->J:I

    iput-object p2, p0, LR2/d;->K:LK4/c;

    iput-object p3, p0, LR2/d;->L:LK4/a;

    iput p4, p0, LR2/d;->M:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LR2/d;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, LR2/d;->M:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, LR2/d;->J:I

    iget-object v1, p0, LR2/d;->K:LK4/c;

    iget-object v2, p0, LR2/d;->L:LK4/a;

    invoke-static {v0, v1, v2, p1, p2}, LR2/f;->c(ILK4/c;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, LR2/d;->M:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, LR2/d;->J:I

    iget-object v1, p0, LR2/d;->K:LK4/c;

    iget-object v2, p0, LR2/d;->L:LK4/a;

    invoke-static {v0, v1, v2, p1, p2}, LR2/f;->a(ILK4/c;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
