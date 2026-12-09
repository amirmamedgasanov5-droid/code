.class public final synthetic LT/Y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/String;)V
    .locals 0

    iput p1, p0, LT/Y;->I:I

    iput-object p2, p0, LT/Y;->J:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LT/Y;->J:Ljava/lang/String;

    iget v1, p0, LT/Y;->I:I

    packed-switch v1, :pswitch_data_0

    check-cast p1, LY2/b;

    const-string v1, "it"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    iget-object p1, p1, LY2/b;->b:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, Lo1/j;

    sget-object v1, Lo1/v;->a:[LQ4/h;

    sget-object v1, Lo1/t;->a:Lo1/w;

    invoke-static {v0}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    const/4 v0, 0x5

    invoke-static {p1, v0}, Lo1/v;->c(Lo1/j;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
