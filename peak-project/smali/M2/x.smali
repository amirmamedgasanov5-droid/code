.class public final synthetic LM2/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/T0;


# direct methods
.method public synthetic constructor <init>(Lv0/T0;I)V
    .locals 0

    iput p2, p0, LM2/x;->I:I

    iput-object p1, p0, LM2/x;->J:Lv0/T0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, LM2/x;->J:Lv0/T0;

    iget v1, p0, LM2/x;->I:I

    packed-switch v1, :pswitch_data_0

    sget-object v1, Lq0/J;->a:LR/o;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LN0/b;

    iget-wide v0, v0, LN0/b;->a:J

    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    return-object v2

    :pswitch_0
    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
