.class public final synthetic LZ2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LZ2/e;->I:I

    iput-object p2, p0, LZ2/e;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LZ2/e;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lv1/n;

    check-cast p2, Lv1/y;

    check-cast p3, Lv1/u;

    check-cast p4, Lv1/v;

    iget-object v0, p0, LZ2/e;->J:Ljava/lang/Object;

    check-cast v0, Lz1/c;

    iget-object v1, v0, Lz1/c;->M:Lv1/m;

    iget p3, p3, Lv1/u;->a:I

    check-cast v1, Lv1/o;

    iget p4, p4, Lv1/v;->a:I

    invoke-virtual {v1, p1, p2, p3, p4}, Lv1/o;->b(Lv1/n;Lv1/y;II)Lv1/L;

    move-result-object p1

    instance-of p2, p1, Lv1/K;

    const-string p3, "null cannot be cast to non-null type android.graphics.Typeface"

    if-nez p2, :cond_0

    new-instance p2, Lz1/l;

    iget-object p4, v0, Lz1/c;->R:Lz1/l;

    invoke-direct {p2, p1, p4}, Lz1/l;-><init>(Lv1/L;Lz1/l;)V

    iput-object p2, v0, Lz1/c;->R:Lz1/l;

    iget-object p1, p2, Lz1/l;->c:Ljava/lang/Object;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    check-cast p1, Lv1/K;

    iget-object p1, p1, Lv1/K;->I:Ljava/lang/Object;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/graphics/Typeface;

    :goto_0
    return-object p1

    :pswitch_0
    check-cast p1, LQ/l;

    check-cast p2, Lx2/k;

    check-cast p3, Lv0/r;

    check-cast p4, Ljava/lang/Integer;

    const-string p4, "$this$composable"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "it"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LZ2/e;->J:Ljava/lang/Object;

    check-cast p1, Lx2/C;

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p4

    if-nez p2, :cond_1

    sget-object p2, Lv0/n;->a:Lv0/U;

    if-ne p4, p2, :cond_2

    :cond_1
    new-instance p4, LZ2/b;

    const/4 p2, 0x0

    invoke-direct {p4, p1, p2}, LZ2/b;-><init>(Lx2/C;I)V

    invoke-virtual {p3, p4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast p4, LK4/a;

    const/4 p1, 0x0

    invoke-static {p4, p3, p1}, LR2/a;->a(LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
