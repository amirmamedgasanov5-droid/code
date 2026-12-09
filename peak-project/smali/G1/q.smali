.class public final LG1/q;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# static fields
.field public static final J:LG1/q;

.field public static final K:LG1/q;

.field public static final L:LG1/q;

.field public static final M:LG1/q;

.field public static final N:LG1/q;

.field public static final O:LG1/q;

.field public static final P:LG1/q;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, LG1/q;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LG1/q;-><init>(II)V

    sput-object v0, LG1/q;->J:LG1/q;

    new-instance v0, LG1/q;

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, LG1/q;-><init>(II)V

    sput-object v0, LG1/q;->K:LG1/q;

    new-instance v0, LG1/q;

    const/4 v1, 0x2

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, LG1/q;-><init>(II)V

    sput-object v0, LG1/q;->L:LG1/q;

    new-instance v0, LG1/q;

    const/4 v1, 0x2

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, LG1/q;-><init>(II)V

    sput-object v0, LG1/q;->M:LG1/q;

    new-instance v0, LG1/q;

    const/4 v1, 0x2

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, LG1/q;-><init>(II)V

    sput-object v0, LG1/q;->N:LG1/q;

    new-instance v0, LG1/q;

    const/4 v1, 0x2

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, LG1/q;-><init>(II)V

    sput-object v0, LG1/q;->O:LG1/q;

    new-instance v0, LG1/q;

    const/4 v1, 0x2

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, LG1/q;-><init>(II)V

    sput-object v0, LG1/q;->P:LG1/q;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, LG1/q;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LG1/q;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lg1/I;

    check-cast p2, LD1/m;

    invoke-static {p1}, Landroidx/compose/ui/viewinterop/a;->c(Lg1/I;)LG1/w;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutDirection(I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lg1/I;

    check-cast p2, LA2/f;

    invoke-static {p1}, Landroidx/compose/ui/viewinterop/a;->c(Lg1/I;)LG1/w;

    move-result-object p1

    invoke-virtual {p1, p2}, LG1/n;->setSavedStateRegistryOwner(LA2/f;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lg1/I;

    check-cast p2, Landroidx/lifecycle/u;

    invoke-static {p1}, Landroidx/compose/ui/viewinterop/a;->c(Lg1/I;)LG1/w;

    move-result-object p1

    invoke-virtual {p1, p2}, LG1/n;->setLifecycleOwner(Landroidx/lifecycle/u;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, Lg1/I;

    check-cast p2, LD1/c;

    invoke-static {p1}, Landroidx/compose/ui/viewinterop/a;->c(Lg1/I;)LG1/w;

    move-result-object p1

    invoke-virtual {p1, p2}, LG1/n;->setDensity(LD1/c;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    check-cast p1, Lg1/I;

    check-cast p2, LH0/q;

    invoke-static {p1}, Landroidx/compose/ui/viewinterop/a;->c(Lg1/I;)LG1/w;

    move-result-object p1

    invoke-virtual {p1, p2}, LG1/n;->setModifier(LH0/q;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    check-cast p1, Lg1/I;

    check-cast p2, LK4/c;

    invoke-static {p1}, Landroidx/compose/ui/viewinterop/a;->c(Lg1/I;)LG1/w;

    move-result-object p1

    invoke-virtual {p1, p2}, LG1/w;->setReleaseBlock(LK4/c;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_5
    check-cast p1, Lg1/I;

    check-cast p2, LK4/c;

    invoke-static {p1}, Landroidx/compose/ui/viewinterop/a;->c(Lg1/I;)LG1/w;

    move-result-object p1

    invoke-virtual {p1, p2}, LG1/w;->setUpdateBlock(LK4/c;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
