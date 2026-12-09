.class public final LM0/k;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LM0/k;->I:I

    iput-object p3, p0, LM0/k;->K:Ljava/lang/Object;

    iput p1, p0, LM0/k;->J:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LM0/k;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Le1/W;

    iget v0, p0, LM0/k;->J:I

    neg-int v0, v0

    iget-object v1, p0, LM0/k;->K:Ljava/lang/Object;

    check-cast v1, Le1/X;

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LM0/v;

    iget v0, p0, LM0/k;->J:I

    invoke-virtual {p1, v0}, LM0/v;->o1(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object v0, p0, LM0/k;->K:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/u;

    iput-object p1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
