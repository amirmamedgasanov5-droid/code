.class public final LZ0/h;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lkotlin/jvm/internal/u;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/u;I)V
    .locals 0

    iput p2, p0, LZ0/h;->I:I

    iput-object p1, p0, LZ0/h;->J:Lkotlin/jvm/internal/u;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LZ0/h;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/String;

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LZ0/h;->J:Lkotlin/jvm/internal/u;

    iget-object v0, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    check-cast v0, Landroid/os/Bundle;

    invoke-virtual {v0, p1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, LM0/v;

    iget-object v0, p0, LZ0/h;->J:Lkotlin/jvm/internal/u;

    iput-object p1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_1
    check-cast p1, La1/e;

    iget-boolean v0, p1, La1/e;->Y:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p1, La1/e;->Z:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, LZ0/h;->J:Lkotlin/jvm/internal/u;

    iput-object p1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    :cond_2
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_2
    check-cast p1, La1/e;

    sget-object v0, Lg1/F0;->I:Lg1/F0;

    iget-boolean v1, p1, La1/e;->Z:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, LZ0/h;->J:Lkotlin/jvm/internal/u;

    iput-object p1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iget-boolean p1, p1, La1/e;->Y:Z

    if-eqz p1, :cond_3

    sget-object v0, Lg1/F0;->J:Lg1/F0;

    :cond_3
    return-object v0

    :pswitch_3
    check-cast p1, La1/e;

    iget-object v0, p0, LZ0/h;->J:Lkotlin/jvm/internal/u;

    iget-object v1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    if-nez v1, :cond_4

    iget-boolean v2, p1, La1/e;->Z:Z

    if-eqz v2, :cond_4

    iput-object p1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    goto :goto_1

    :cond_4
    if-eqz v1, :cond_5

    iget-boolean v1, p1, La1/e;->Y:Z

    if-eqz v1, :cond_5

    iget-boolean v1, p1, La1/e;->Z:Z

    if-eqz v1, :cond_5

    iput-object p1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    :cond_5
    :goto_1
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_4
    check-cast p1, Lg1/G0;

    move-object v0, p1

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, LZ0/h;->J:Lkotlin/jvm/internal/u;

    iput-object p1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    const/4 p1, 0x0

    goto :goto_2

    :cond_6
    const/4 p1, 0x1

    :goto_2
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
