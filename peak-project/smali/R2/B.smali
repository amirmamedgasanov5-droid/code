.class public final synthetic LR2/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Le1/X;


# direct methods
.method public synthetic constructor <init>(Le1/X;I)V
    .locals 0

    iput p2, p0, LR2/B;->I:I

    iput-object p1, p0, LR2/B;->J:Le1/X;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LR2/B;->I:I

    check-cast p1, Le1/W;

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LR2/B;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget-object v0, p0, LR2/B;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget-object v0, p0, LR2/B;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    iget-object v0, p0, LR2/B;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    iget-object v0, p0, LR2/B;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    iget-object v0, p0, LR2/B;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_5
    invoke-virtual {p1}, Le1/W;->q()LD1/m;

    move-result-object v0

    sget-object v1, LD1/m;->I:LD1/m;

    iget-object v2, p0, LR2/B;->J:Le1/X;

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Le1/W;->y()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Le1/W;->y()I

    move-result v0

    iget v1, v2, Le1/X;->I:I

    sub-int/2addr v0, v1

    long-to-int v1, v3

    sub-int/2addr v0, v1

    int-to-long v3, v0

    const/16 v0, 0x20

    shl-long/2addr v3, v0

    int-to-long v0, v1

    const-wide v7, 0xffffffffL

    and-long/2addr v0, v7

    or-long/2addr v0, v3

    invoke-static {p1, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v3, v2, Le1/X;->M:J

    invoke-static {v0, v1, v3, v4}, LD1/j;->d(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v0, v1, v5, v6}, Le1/X;->H0(JFLK4/c;)V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {p1, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v0, v2, Le1/X;->M:J

    invoke-static {v3, v4, v0, v1}, LD1/j;->d(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v0, v1, v5, v6}, Le1/X;->H0(JFLK4/c;)V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_6
    iget-object v0, p0, LR2/B;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_7
    const-string v0, "$this$layout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LR2/B;->J:Le1/X;

    iget v1, v0, Le1/X;->J:I

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_8
    const-string v0, "$this$layout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LR2/B;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
