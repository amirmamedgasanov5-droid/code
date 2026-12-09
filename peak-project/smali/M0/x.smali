.class public final LM0/x;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LM0/v;

.field public final synthetic K:LM0/v;

.field public final synthetic L:I

.field public final synthetic M:LG1/i;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LM0/v;LM0/v;Ljava/lang/Object;ILG1/i;I)V
    .locals 0

    iput p6, p0, LM0/x;->I:I

    iput-object p1, p0, LM0/x;->J:LM0/v;

    iput-object p2, p0, LM0/x;->K:LM0/v;

    iput-object p3, p0, LM0/x;->N:Ljava/lang/Object;

    iput p4, p0, LM0/x;->L:I

    iput-object p5, p0, LM0/x;->M:LG1/i;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, LM0/x;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Le1/d;

    iget-object v0, p0, LM0/x;->K:LM0/v;

    invoke-static {v0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    check-cast v1, LM0/m;

    iget-object v1, v1, LM0/m;->h:LM0/v;

    iget-object v2, p0, LM0/x;->J:LM0/v;

    if-eq v2, v1, :cond_0

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_0
    iget-object v1, p0, LM0/x;->M:LG1/i;

    iget-object v2, p0, LM0/x;->N:Ljava/lang/Object;

    check-cast v2, LN0/c;

    iget v3, p0, LM0/x;->L:I

    invoke-static {v3, v1, v0, v2}, LM0/f;->B(ILG1/i;LM0/v;LN0/c;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v0, :cond_2

    invoke-interface {p1}, Le1/d;->a()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    move-object p1, v1

    :goto_1
    return-object p1

    :pswitch_0
    check-cast p1, Le1/d;

    iget-object v0, p0, LM0/x;->K:LM0/v;

    invoke-static {v0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    check-cast v1, LM0/m;

    iget-object v1, v1, LM0/m;->h:LM0/v;

    iget-object v2, p0, LM0/x;->J:LM0/v;

    if-eq v2, v1, :cond_3

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_3

    :cond_3
    iget-object v1, p0, LM0/x;->M:LG1/i;

    iget-object v2, p0, LM0/x;->N:Ljava/lang/Object;

    check-cast v2, LM0/v;

    iget v3, p0, LM0/x;->L:I

    invoke-static {v0, v2, v3, v1}, LM0/f;->C(LM0/v;LM0/v;ILG1/i;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v0, :cond_5

    invoke-interface {p1}, Le1/d;->a()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    move-object p1, v1

    :goto_3
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
