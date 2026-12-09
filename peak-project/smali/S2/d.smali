.class public final synthetic LS2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ZILv0/d0;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LS2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LS2/d;->J:Z

    iput p2, p0, LS2/d;->K:I

    iput-object p3, p0, LS2/d;->L:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ZLK4/c;I)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LS2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LS2/d;->J:Z

    iput-object p2, p0, LS2/d;->L:Ljava/lang/Object;

    iput p3, p0, LS2/d;->K:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, LS2/d;->I:I

    packed-switch v0, :pswitch_data_0

    iget-boolean v0, p0, LS2/d;->J:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget v0, p0, LS2/d;->K:I

    :goto_0
    iget-object v1, p0, LS2/d;->L:Ljava/lang/Object;

    check-cast v1, Lv0/d0;

    invoke-virtual {v1, v0}, Lv0/d0;->i(I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-boolean v0, p0, LS2/d;->J:Z

    if-eqz v0, :cond_1

    iget v0, p0, LS2/d;->K:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LS2/d;->L:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
