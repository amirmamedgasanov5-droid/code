.class public final LH1/k;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lc/a;Lb/l;Ljava/lang/String;Lf/a;Lv0/Y;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LH1/k;->I:I

    .line 1
    iput-object p1, p0, LH1/k;->K:Ljava/lang/Object;

    iput-object p2, p0, LH1/k;->L:Ljava/lang/Object;

    iput-object p3, p0, LH1/k;->J:Ljava/lang/Object;

    iput-object p4, p0, LH1/k;->M:Ljava/lang/Object;

    iput-object p5, p0, LH1/k;->N:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p6, p0, LH1/k;->I:I

    iput-object p1, p0, LH1/k;->K:Ljava/lang/Object;

    iput-object p2, p0, LH1/k;->L:Ljava/lang/Object;

    iput-object p3, p0, LH1/k;->M:Ljava/lang/Object;

    iput-object p4, p0, LH1/k;->J:Ljava/lang/Object;

    iput-object p5, p0, LH1/k;->N:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, LH1/k;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lx2/k;

    const-string v0, "entry"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LH1/k;->K:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/q;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lkotlin/jvm/internal/q;->I:Z

    iget-object v0, p0, LH1/k;->L:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    iget-object v3, p0, LH1/k;->M:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/s;

    iget v4, v3, Lkotlin/jvm/internal/s;->I:I

    add-int/2addr v2, v1

    invoke-virtual {v0, v4, v2}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v0

    iput v2, v3, Lkotlin/jvm/internal/s;->I:I

    goto :goto_0

    :cond_0
    sget-object v0, Ly4/s;->I:Ly4/s;

    :goto_0
    iget-object v1, p1, Lx2/k;->J:Lx2/w;

    iget-object v2, p0, LH1/k;->J:Ljava/lang/Object;

    check-cast v2, Lx2/C;

    iget-object v3, p0, LH1/k;->N:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    invoke-virtual {v2, v1, v3, p1, v0}, Lx2/C;->a(Lx2/w;Landroid/os/Bundle;Lx2/k;Ljava/util/List;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lv0/H;

    new-instance p1, LC/e;

    iget-object v0, p0, LH1/k;->N:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    const/16 v1, 0x9

    invoke-direct {p1, v1, v0}, LC/e;-><init>(ILjava/lang/Object;)V

    iget-object v0, p0, LH1/k;->M:Ljava/lang/Object;

    check-cast v0, Lf/a;

    iget-object v1, p0, LH1/k;->L:Ljava/lang/Object;

    check-cast v1, Lb/l;

    iget-object v2, p0, LH1/k;->J:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2, v0, p1}, Lb/l;->c(Ljava/lang/String;Lf/a;Le/b;)Le/e;

    move-result-object p1

    iget-object v0, p0, LH1/k;->K:Ljava/lang/Object;

    check-cast v0, Lc/a;

    iput-object p1, v0, Lc/a;->a:Le/e;

    new-instance p1, LH1/b;

    const/16 v1, 0xa

    invoke-direct {p1, v1, v0}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object p1

    :pswitch_1
    check-cast p1, Lv0/H;

    iget-object p1, p0, LH1/k;->K:Ljava/lang/Object;

    check-cast p1, LH1/J;

    iget-object v0, p1, LH1/J;->W:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p1, LH1/J;->V:Landroid/view/WindowManager;

    invoke-interface {v1, p1, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, LH1/k;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, LH1/k;->N:Ljava/lang/Object;

    check-cast v1, LD1/m;

    iget-object v2, p0, LH1/k;->L:Ljava/lang/Object;

    check-cast v2, LK4/a;

    iget-object v3, p0, LH1/k;->M:Ljava/lang/Object;

    check-cast v3, LH1/N;

    invoke-virtual {p1, v2, v3, v0, v1}, LH1/J;->j(LK4/a;LH1/N;Ljava/lang/String;LD1/m;)V

    new-instance v0, LH1/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
