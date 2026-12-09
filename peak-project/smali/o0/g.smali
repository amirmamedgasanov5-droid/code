.class public final synthetic Lo0/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lo0/h;


# direct methods
.method public synthetic constructor <init>(Lo0/h;I)V
    .locals 0

    .line 1
    iput p2, p0, Lo0/g;->I:I

    iput-object p1, p0, Lo0/g;->J:Lo0/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lo0/h;Lo1/j;)V
    .locals 0

    .line 2
    const/4 p2, 0x3

    iput p2, p0, Lo0/g;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0/g;->J:Lo0/h;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lo0/g;->J:Lo0/h;

    iget v3, p0, Lo0/g;->I:I

    packed-switch v3, :pswitch_data_0

    check-cast p1, Lr1/g;

    iget-boolean v3, v2, Lo0/h;->b0:Z

    if-nez v3, :cond_3

    iget-boolean v3, v2, Lo0/h;->c0:Z

    if-nez v3, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v3, v2, Lo0/h;->a0:Lf0/T;

    iget-object v3, v3, Lf0/T;->e:Lw1/B;

    if-eqz v3, :cond_1

    new-instance v4, Lw1/i;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v5, Lw1/a;

    invoke-direct {v5, p1, v0}, Lw1/a;-><init>(Lr1/g;I)V

    const/4 p1, 0x2

    new-array p1, p1, [Lw1/g;

    aput-object v4, p1, v1

    aput-object v5, p1, v0

    invoke-static {p1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object v1, v2, Lo0/h;->a0:Lf0/T;

    iget-object v2, v1, Lf0/T;->d:Lk/t;

    invoke-virtual {v2, p1}, Lk/t;->t(Ljava/util/List;)Lw1/u;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v3, v2, p1}, Lw1/B;->a(Lw1/u;Lw1/u;)V

    iget-object v1, v1, Lf0/T;->v:Lf0/q;

    invoke-virtual {v1, p1}, Lf0/q;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    :cond_1
    iget-object v3, v2, Lo0/h;->Z:Lw1/u;

    iget-object v4, v3, Lw1/u;->a:Lr1/g;

    iget-object v4, v4, Lr1/g;->J:Ljava/lang/String;

    sget v5, Lr1/M;->c:I

    iget-wide v5, v3, Lw1/u;->b:J

    const/16 v3, 0x20

    shr-long v7, v5, v3

    long-to-int v7, v7

    const-wide v8, 0xffffffffL

    and-long/2addr v5, v8

    long-to-int v5, v5

    const-string v6, "<this>"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "replacement"

    invoke-static {p1, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    if-lt v5, v7, :cond_2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4, v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v6, v4, v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v4, v2, Lo0/h;->Z:Lw1/u;

    iget-wide v4, v4, Lw1/u;->b:J

    shr-long v3, v4, v3

    long-to-int v3, v3

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, v3

    invoke-static {p1, p1}, Lr1/D;->b(II)J

    move-result-wide v3

    iget-object p1, v2, Lo0/h;->a0:Lf0/T;

    iget-object p1, p1, Lf0/T;->v:Lf0/q;

    new-instance v2, Lw1/u;

    const/4 v5, 0x4

    invoke-direct {v2, v5, v3, v4, v1}, Lw1/u;-><init>(IJLjava/lang/String;)V

    invoke-virtual {p1, v2}, Lf0/q;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "End index ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") is less than start index ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    move v0, v1

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, Lr1/g;

    iget-object v0, v2, Lo0/h;->a0:Lf0/T;

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    iget-boolean v1, v2, Lo0/h;->b0:Z

    iget-boolean v2, v2, Lo0/h;->c0:Z

    invoke-static {v0, p1, v1, v2}, Lo0/h;->n1(Lf0/T;Ljava/lang/String;ZZ)V

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_1
    check-cast p1, Ljava/util/List;

    iget-object v3, v2, Lo0/h;->a0:Lf0/T;

    invoke-virtual {v3}, Lf0/T;->d()Lf0/v0;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v1, v2, Lo0/h;->a0:Lf0/T;

    invoke-virtual {v1}, Lf0/T;->d()Lf0/v0;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v1, v1, Lf0/v0;->a:Lr1/J;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_2
    check-cast p1, Lr1/g;

    iget-object v0, v2, Lo0/h;->a0:Lf0/T;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, v0, Lf0/T;->t:Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, v2, Lo0/h;->a0:Lf0/T;

    iget-object v0, v0, Lf0/T;->s:Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, v2, Lo0/h;->a0:Lf0/T;

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    iget-boolean v3, v2, Lo0/h;->b0:Z

    iget-boolean v2, v2, Lo0/h;->c0:Z

    invoke-static {v0, p1, v3, v2}, Lo0/h;->n1(Lf0/T;Ljava/lang/String;ZZ)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
