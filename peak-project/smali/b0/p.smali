.class public final synthetic Lb0/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LR0/c;

.field public final synthetic K:Lb0/y;


# direct methods
.method public synthetic constructor <init>(LR0/c;Lb0/y;I)V
    .locals 0

    iput p3, p0, Lb0/p;->I:I

    iput-object p1, p0, Lb0/p;->J:LR0/c;

    iput-object p2, p0, Lb0/p;->K:Lb0/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lb0/p;->I:I

    check-cast p1, LR/c;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object v0, p0, Lb0/p;->J:LR0/c;

    invoke-virtual {v0, p1}, LR0/c;->g(F)V

    iget-object p1, p0, Lb0/p;->K:Lb0/y;

    iget-object p1, p1, Lb0/y;->c:LA2/e;

    invoke-virtual {p1}, LA2/e;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object v0, p0, Lb0/p;->J:LR0/c;

    invoke-virtual {v0, p1}, LR0/c;->g(F)V

    iget-object p1, p0, Lb0/p;->K:Lb0/y;

    iget-object p1, p1, Lb0/y;->c:LA2/e;

    invoke-virtual {p1}, LA2/e;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
