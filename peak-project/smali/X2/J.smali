.class public final synthetic LX2/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LX2/Q;


# direct methods
.method public synthetic constructor <init>(LX2/Q;I)V
    .locals 0

    iput p2, p0, LX2/J;->I:I

    iput-object p1, p0, LX2/J;->J:LX2/Q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, LX2/J;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LX2/J;->J:LX2/Q;

    const/4 v1, 0x0

    iput-boolean v1, v0, LX2/Q;->d:Z

    invoke-virtual {v0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "<this>"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-gez v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-static {v1, v2}, LS4/j;->x(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, LX2/Q;->e(Ljava/lang/String;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    const/16 v0, 0x30

    iget-object v1, p0, LX2/J;->J:LX2/Q;

    invoke-virtual {v1, v0}, LX2/Q;->b(C)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, LX2/J;->J:LX2/Q;

    iget-object v1, v0, LX2/Q;->c:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    iget-boolean v1, v0, LX2/Q;->d:Z

    const-string v2, "0."

    if-eqz v1, :cond_2

    invoke-virtual {v0, v2}, LX2/Q;->e(Ljava/lang/String;)V

    const/4 v1, 0x0

    iput-boolean v1, v0, LX2/Q;->d:Z

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x2e

    invoke-static {v1, v3}, LS4/j;->k(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x6

    if-ge v1, v3, :cond_4

    invoke-virtual {v0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "."

    invoke-static {v1, v2}, Lk/A;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v0, v2}, LX2/Q;->e(Ljava/lang/String;)V

    :cond_4
    :goto_2
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
