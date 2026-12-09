.class public final Lo1/m;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/String;)V
    .locals 0

    iput p1, p0, Lo1/m;->I:I

    iput-object p2, p0, Lo1/m;->J:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, Lo1/m;->J:Ljava/lang/String;

    iget v2, p0, Lo1/m;->I:I

    packed-switch v2, :pswitch_data_0

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, Lo1/j;

    sget-object v2, Lo1/v;->a:[LQ4/h;

    sget-object v2, Lo1/t;->a:Lo1/w;

    invoke-static {v1}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    const/4 v1, 0x5

    invoke-static {p1, v1}, Lo1/v;->c(Lo1/j;I)V

    return-object v0

    :pswitch_1
    check-cast p1, Lo1/j;

    sget-object v2, Lo1/v;->a:[LQ4/h;

    sget-object v2, Lo1/t;->a:Lo1/w;

    invoke-static {v1}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
