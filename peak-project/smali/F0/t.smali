.class public final synthetic LF0/t;
.super Ljava/lang/Object;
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

    .line 1
    iput p2, p0, LF0/t;->I:I

    iput-object p3, p0, LF0/t;->K:Ljava/lang/Object;

    iput p1, p0, LF0/t;->J:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ILjava/util/Collection;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LF0/t;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LF0/t;->J:I

    iput-object p2, p0, LF0/t;->K:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LF0/t;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lb0/L;

    iget-object v0, p0, LF0/t;->K:Ljava/lang/Object;

    check-cast v0, La0/s;

    iget-object v0, v0, La0/s;->a:La0/a;

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, LF0/h;->e()LK4/c;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    invoke-static {v1}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v4

    invoke-static {v1, v4, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    iget v1, p1, Lb0/L;->a:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_1

    iget v1, v0, La0/a;->a:I

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-ge v0, v1, :cond_3

    iget v3, p0, LF0/t;->J:I

    add-int/2addr v3, v0

    iget-object v4, p1, Lb0/L;->c:Lb0/N;

    iget-object v5, v4, Lb0/N;->c:LD/j;

    if-nez v5, :cond_2

    goto :goto_2

    :cond_2
    iget-object v6, p1, Lb0/L;->b:Ljava/util/ArrayList;

    new-instance v7, Lb0/Y;

    iget-object v8, v5, LD/j;->e:Ljava/lang/Object;

    check-cast v8, Lb0/Z;

    instance-of v8, v8, Lb0/b;

    iget-object v4, v4, Lb0/N;->b:LB/d;

    invoke-direct {v7, v5, v3, v4, v2}, Lb0/Y;-><init>(LD/j;ILB/d;LZ2/d;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Le1/W;

    const-string v0, "$this$layout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LF0/t;->K:Ljava/lang/Object;

    check-cast v0, Le1/X;

    const/4 v1, 0x0

    iget v2, p0, LF0/t;->J:I

    invoke-static {p1, v0, v1, v2}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Ljava/util/List;

    iget v0, p0, LF0/t;->J:I

    iget-object v1, p0, LF0/t;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {p1, v0, v1}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
