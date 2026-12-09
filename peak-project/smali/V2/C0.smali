.class public final synthetic LV2/C0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LU4/w;Landroid/content/Context;Z)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LV2/C0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/C0;->K:Ljava/lang/Object;

    iput-object p2, p0, LV2/C0;->L:Ljava/lang/Object;

    iput-boolean p3, p0, LV2/C0;->J:Z

    return-void
.end method

.method public synthetic constructor <init>(ZLK4/a;Lv0/d0;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LV2/C0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LV2/C0;->J:Z

    iput-object p2, p0, LV2/C0;->K:Ljava/lang/Object;

    iput-object p3, p0, LV2/C0;->L:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, LV2/C0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-boolean v0, p0, LV2/C0;->J:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LV2/C0;->K:Ljava/lang/Object;

    check-cast v0, LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v0, p0, LV2/C0;->L:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lv0/d0;->i(I)V

    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    new-instance v0, LV2/F0;

    iget-object v1, p0, LV2/C0;->L:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    iget-boolean v2, p0, LV2/C0;->J:Z

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, LV2/F0;-><init>(Landroid/content/Context;ZLB4/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, LV2/C0;->K:Ljava/lang/Object;

    check-cast v2, LU4/w;

    invoke-static {v2, v3, v3, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
