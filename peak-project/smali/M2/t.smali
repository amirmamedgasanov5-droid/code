.class public final synthetic LM2/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:LK4/c;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;LK4/c;II)V
    .locals 0

    iput p4, p0, LM2/t;->I:I

    iput-object p1, p0, LM2/t;->J:Ljava/lang/String;

    iput-object p2, p0, LM2/t;->K:LK4/c;

    iput p3, p0, LM2/t;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, LM2/t;->I:I

    check-cast p1, Lo1/j;

    packed-switch v0, :pswitch_data_0

    const-string v0, "$this$semantics"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lo1/v;->c(Lo1/j;I)V

    new-instance v0, LM2/w;

    iget-object v1, p0, LM2/t;->K:LK4/c;

    iget v2, p0, LM2/t;->L:I

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1}, LM2/w;-><init>(IILjava/lang/Object;)V

    iget-object v1, p0, LM2/t;->J:Ljava/lang/String;

    invoke-static {p1, v1, v0}, Lo1/v;->b(Lo1/j;Ljava/lang/String;LK4/a;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    const-string v0, "$this$semantics"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lo1/v;->c(Lo1/j;I)V

    new-instance v0, LM2/w;

    iget-object v1, p0, LM2/t;->K:LK4/c;

    iget v2, p0, LM2/t;->L:I

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, LM2/w;-><init>(IILjava/lang/Object;)V

    iget-object v1, p0, LM2/t;->J:Ljava/lang/String;

    invoke-static {p1, v1, v0}, Lo1/v;->b(Lo1/j;Ljava/lang/String;LK4/a;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
