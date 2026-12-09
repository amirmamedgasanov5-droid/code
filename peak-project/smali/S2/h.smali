.class public final synthetic LS2/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lv0/Y;Landroid/content/Context;I)V
    .locals 0

    iput p3, p0, LS2/h;->I:I

    iput-object p1, p0, LS2/h;->J:Lv0/Y;

    iput-object p2, p0, LS2/h;->K:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LS2/h;->I:I

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LS2/h;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, LS2/p;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LS2/p;

    iget v1, v1, LS2/p;->a:I

    sub-int v3, v1, p1

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LS2/p;

    iget p1, p1, LS2/p;->f:I

    add-int/lit8 v8, p1, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v9, 0x1e

    invoke-static/range {v2 .. v9}, LS2/p;->a(LS2/p;IIIIIII)LS2/p;

    move-result-object p1

    iget-object v1, p0, LS2/h;->K:Landroid/content/Context;

    invoke-virtual {p1, v1}, LS2/p;->b(Landroid/content/Context;)V

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget-object v0, p0, LS2/h;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, LS2/p;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LS2/p;

    iget v1, v1, LS2/p;->a:I

    sub-int v3, v1, p1

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LS2/p;

    iget p1, p1, LS2/p;->e:I

    add-int/lit8 v7, p1, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v9, 0x2e

    invoke-static/range {v2 .. v9}, LS2/p;->a(LS2/p;IIIIIII)LS2/p;

    move-result-object p1

    iget-object v1, p0, LS2/h;->K:Landroid/content/Context;

    invoke-virtual {p1, v1}, LS2/p;->b(Landroid/content/Context;)V

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget-object v0, p0, LS2/h;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, LS2/p;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LS2/p;

    iget v1, v1, LS2/p;->a:I

    sub-int v3, v1, p1

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LS2/p;

    iget p1, p1, LS2/p;->d:I

    add-int/lit8 v6, p1, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v9, 0x36

    invoke-static/range {v2 .. v9}, LS2/p;->a(LS2/p;IIIIIII)LS2/p;

    move-result-object p1

    iget-object v1, p0, LS2/h;->K:Landroid/content/Context;

    invoke-virtual {p1, v1}, LS2/p;->b(Landroid/content/Context;)V

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    iget-object v0, p0, LS2/h;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, LS2/p;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LS2/p;

    iget v1, v1, LS2/p;->a:I

    sub-int v3, v1, p1

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LS2/p;

    iget p1, p1, LS2/p;->c:I

    add-int/lit8 v5, p1, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/16 v9, 0x3a

    invoke-static/range {v2 .. v9}, LS2/p;->a(LS2/p;IIIIIII)LS2/p;

    move-result-object p1

    iget-object v1, p0, LS2/h;->K:Landroid/content/Context;

    invoke-virtual {p1, v1}, LS2/p;->b(Landroid/content/Context;)V

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
