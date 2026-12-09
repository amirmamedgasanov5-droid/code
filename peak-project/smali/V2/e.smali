.class public final LV2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:LU4/w;

.field public final synthetic c:LR/c;

.field public final synthetic d:LK4/a;


# direct methods
.method public synthetic constructor <init>(LU4/w;LR/c;LK4/a;I)V
    .locals 0

    iput p4, p0, LV2/e;->a:I

    iput-object p1, p0, LV2/e;->b:LU4/w;

    iput-object p2, p0, LV2/e;->c:LR/c;

    iput-object p3, p0, LV2/e;->d:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LV2/e;->a:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lkotlin/jvm/internal/r;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v7, LV2/c;

    const/4 v1, 0x2

    invoke-direct {v7, v0, v1}, LV2/c;-><init>(Lkotlin/jvm/internal/r;I)V

    new-instance v8, LV2/d;

    iget-object v4, p0, LV2/e;->c:LR/c;

    iget-object v5, p0, LV2/e;->d:LK4/a;

    iget-object v3, p0, LV2/e;->b:LU4/w;

    const/4 v6, 0x2

    move-object v1, v8

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, LV2/d;-><init>(Lkotlin/jvm/internal/r;LU4/w;LR/c;LK4/a;I)V

    new-instance v1, LV/E;

    const/4 v2, 0x4

    invoke-direct {v1, v0, v2}, LV/E;-><init>(Lkotlin/jvm/internal/r;I)V

    invoke-static {p1, v7, v8, v1, p2}, LV/K;->f(La1/u;LK4/c;LK4/a;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p1

    :pswitch_0
    new-instance v6, Lkotlin/jvm/internal/r;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    new-instance v7, LV2/c;

    const/4 v0, 0x1

    invoke-direct {v7, v6, v0}, LV2/c;-><init>(Lkotlin/jvm/internal/r;I)V

    new-instance v8, LV2/d;

    iget-object v3, p0, LV2/e;->c:LR/c;

    iget-object v4, p0, LV2/e;->d:LK4/a;

    iget-object v2, p0, LV2/e;->b:LU4/w;

    const/4 v5, 0x1

    move-object v0, v8

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, LV2/d;-><init>(Lkotlin/jvm/internal/r;LU4/w;LR/c;LK4/a;I)V

    new-instance v0, LV/E;

    const/4 v1, 0x3

    invoke-direct {v0, v6, v1}, LV/E;-><init>(Lkotlin/jvm/internal/r;I)V

    invoke-static {p1, v7, v8, v0, p2}, LV/K;->f(La1/u;LK4/c;LK4/a;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_1

    goto :goto_1

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_1
    return-object p1

    :pswitch_1
    new-instance v6, Lkotlin/jvm/internal/r;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    new-instance v7, LV2/c;

    const/4 v0, 0x0

    invoke-direct {v7, v6, v0}, LV2/c;-><init>(Lkotlin/jvm/internal/r;I)V

    new-instance v8, LV2/d;

    iget-object v3, p0, LV2/e;->c:LR/c;

    iget-object v4, p0, LV2/e;->d:LK4/a;

    iget-object v2, p0, LV2/e;->b:LU4/w;

    const/4 v5, 0x0

    move-object v0, v8

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, LV2/d;-><init>(Lkotlin/jvm/internal/r;LU4/w;LR/c;LK4/a;I)V

    new-instance v0, LV/E;

    const/4 v1, 0x2

    invoke-direct {v0, v6, v1}, LV/E;-><init>(Lkotlin/jvm/internal/r;I)V

    invoke-static {p1, v7, v8, v0, p2}, LV/K;->f(La1/u;LK4/c;LK4/a;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_2

    goto :goto_2

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
