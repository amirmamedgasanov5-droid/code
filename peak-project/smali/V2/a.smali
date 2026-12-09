.class public final synthetic LV2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LU4/w;

.field public final synthetic K:LR/c;

.field public final synthetic L:LK4/a;


# direct methods
.method public synthetic constructor <init>(LU4/w;LR/c;LK4/a;I)V
    .locals 0

    iput p4, p0, LV2/a;->I:I

    iput-object p1, p0, LV2/a;->J:LU4/w;

    iput-object p2, p0, LV2/a;->K:LR/c;

    iput-object p3, p0, LV2/a;->L:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, LV2/a;->I:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, LV2/n0;

    iget-object v1, p0, LV2/a;->L:LK4/a;

    iget-object v2, p0, LV2/a;->K:LR/c;

    iget-object v3, p0, LV2/a;->J:LU4/w;

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, v1, v4}, LV2/n0;-><init>(LR/c;LU4/w;LK4/a;LB4/d;)V

    const/4 v1, 0x3

    invoke-static {v3, v4, v4, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    new-instance v0, LV2/q0;

    iget-object v1, p0, LV2/a;->K:LR/c;

    iget-object v2, p0, LV2/a;->L:LK4/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, LV2/q0;-><init>(LR/c;LK4/a;LB4/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, LV2/a;->J:LU4/w;

    invoke-static {v2, v3, v3, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    new-instance v0, LV2/N;

    iget-object v1, p0, LV2/a;->K:LR/c;

    iget-object v2, p0, LV2/a;->L:LK4/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, LV2/N;-><init>(LR/c;LK4/a;LB4/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, LV2/a;->J:LU4/w;

    invoke-static {v2, v3, v3, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    new-instance v0, LV2/v;

    iget-object v1, p0, LV2/a;->K:LR/c;

    iget-object v2, p0, LV2/a;->L:LK4/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, LV2/v;-><init>(LR/c;LK4/a;LB4/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, LV2/a;->J:LU4/w;

    invoke-static {v2, v3, v3, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    new-instance v0, LV2/f;

    iget-object v1, p0, LV2/a;->K:LR/c;

    iget-object v2, p0, LV2/a;->L:LK4/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, LV2/f;-><init>(LR/c;LK4/a;LB4/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, LV2/a;->J:LU4/w;

    invoke-static {v2, v3, v3, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
