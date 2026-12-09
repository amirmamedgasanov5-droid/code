.class public final Lg1/b;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lg1/c;


# direct methods
.method public synthetic constructor <init>(Lg1/c;I)V
    .locals 0

    iput p2, p0, Lg1/b;->I:I

    iput-object p1, p0, Lg1/b;->J:Lg1/c;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lg1/b;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lg1/b;->J:Lg1/c;

    iget-object v1, v0, Lg1/c;->W:LH0/o;

    const-string v2, "null cannot be cast to non-null type androidx.compose.ui.modifier.ModifierLocalConsumer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, LY/Q;

    invoke-virtual {v1, v0}, LY/Q;->e(Lf1/e;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lg1/b;->J:Lg1/c;

    invoke-virtual {v0}, Lg1/c;->m1()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
