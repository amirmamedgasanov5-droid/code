.class public final synthetic LX2/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:[I

.field public final synthetic K:LX2/Y;

.field public final synthetic L:Lv0/Y;

.field public final synthetic M:Lv0/Y;


# direct methods
.method public synthetic constructor <init>([ILX2/Y;Lv0/Y;Lv0/Y;I)V
    .locals 0

    iput p5, p0, LX2/i;->I:I

    iput-object p1, p0, LX2/i;->J:[I

    iput-object p2, p0, LX2/i;->K:LX2/Y;

    iput-object p3, p0, LX2/i;->L:Lv0/Y;

    iput-object p4, p0, LX2/i;->M:Lv0/Y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, LX2/i;->I:I

    check-cast p1, Ljava/lang/Long;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p0, LX2/i;->J:[I

    const/4 v2, 0x0

    aget v3, p1, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    const v3, 0x3fa66666    # 1.3f

    iget-object v4, p0, LX2/i;->K:LX2/Y;

    invoke-virtual {v4, v0, v1, v3}, LX2/Y;->a(JF)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LX2/i;->L:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x3

    aput v0, p1, v2

    iget-object p1, p0, LX2/i;->M:Lv0/Y;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p0, LX2/i;->J:[I

    const/4 v2, 0x0

    aget v3, p1, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    const/high16 v3, 0x3fc00000    # 1.5f

    iget-object v4, p0, LX2/i;->K:LX2/Y;

    invoke-virtual {v4, v0, v1, v3}, LX2/Y;->a(JF)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LX2/i;->L:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x3

    aput v0, p1, v2

    iget-object p1, p0, LX2/i;->M:Lv0/Y;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
