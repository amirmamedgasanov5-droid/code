.class public final synthetic LT/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LT/B;


# direct methods
.method public synthetic constructor <init>(LT/B;I)V
    .locals 0

    iput p2, p0, LT/a;->I:I

    iput-object p1, p0, LT/a;->J:LT/B;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, LT/a;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LT/a;->J:LT/B;

    iget-object v0, v0, LT/B;->e0:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_0
    sget-object v0, Landroidx/compose/foundation/c;->a:Lv0/B;

    iget-object v1, p0, LT/a;->J:LT/B;

    invoke-static {v1, v0}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LT/b0;

    instance-of v2, v0, LT/g0;

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clickable only supports IndicationNodeFactory instances provided to LocalIndication, but Indication was provided instead. Either migrate the Indication implementation to implement IndicationNodeFactory, or use the other clickable overload that takes an Indication parameter, and explicitly pass LocalIndication.current there. You can also use ComposeFoundationFlags.isNonComposedClickableEnabled to temporarily opt-out; note that this flag will be removed in a future release and is only intended to be a temporary migration aid. The Indication instance provided here was: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LX/a;->a(Ljava/lang/String;)V

    :cond_0
    iget-object v2, v1, LT/B;->g0:LT/g0;

    check-cast v0, LT/g0;

    iput-object v0, v1, LT/B;->g0:LT/g0;

    if-eqz v2, :cond_3

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, v1, LT/B;->h0:Lg1/m;

    if-nez v0, :cond_1

    iget-boolean v2, v1, LT/B;->n0:Z

    if-nez v2, :cond_3

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v1, v0}, Lg1/n;->l1(Lg1/m;)V

    :cond_2
    const/4 v0, 0x0

    iput-object v0, v1, LT/B;->h0:Lg1/m;

    invoke-virtual {v1}, LT/B;->q1()V

    :cond_3
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
