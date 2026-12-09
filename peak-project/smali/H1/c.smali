.class public final LH1/c;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LH1/F;


# direct methods
.method public synthetic constructor <init>(LH1/F;I)V
    .locals 0

    iput p2, p0, LH1/c;->I:I

    iput-object p1, p0, LH1/c;->J:LH1/F;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LH1/c;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lb/v;

    iget-object p1, p0, LH1/c;->J:LH1/F;

    iget-object v0, p1, LH1/F;->M:LH1/D;

    iget-boolean v0, v0, LH1/D;->a:Z

    if-eqz v0, :cond_0

    iget-object p1, p1, LH1/F;->L:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lv0/H;

    new-instance p1, LH1/b;

    iget-object v0, p0, LH1/c;->J:LH1/F;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
