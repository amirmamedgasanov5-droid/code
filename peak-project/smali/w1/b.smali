.class public final Lw1/b;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final J:Lw1/b;

.field public static final K:Lw1/b;

.field public static final L:Lw1/b;

.field public static final M:Lw1/b;

.field public static final N:Lw1/b;

.field public static final O:Lw1/b;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Lw1/b;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lw1/b;-><init>(II)V

    sput-object v0, Lw1/b;->J:Lw1/b;

    new-instance v0, Lw1/b;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lw1/b;-><init>(II)V

    sput-object v0, Lw1/b;->K:Lw1/b;

    new-instance v0, Lw1/b;

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lw1/b;-><init>(II)V

    sput-object v0, Lw1/b;->L:Lw1/b;

    new-instance v0, Lw1/b;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lw1/b;-><init>(II)V

    sput-object v0, Lw1/b;->M:Lw1/b;

    new-instance v0, Lw1/b;

    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lw1/b;-><init>(II)V

    sput-object v0, Lw1/b;->N:Lw1/b;

    new-instance v0, Lw1/b;

    const/4 v1, 0x1

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lw1/b;-><init>(II)V

    sput-object v0, Lw1/b;->O:Lw1/b;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, Lw1/b;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lw1/b;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lw1/j;

    iget p1, p1, Lw1/j;->a:I

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Ljava/util/List;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lw1/j;

    iget p1, p1, Lw1/j;->a:I

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, Ljava/util/List;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    check-cast p1, LO0/G;

    iget-object p1, p1, LO0/G;->a:[F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    check-cast p1, LO0/G;

    iget-object p1, p1, LO0/G;->a:[F

    sget-object p1, Lx4/n;->a:Lx4/n;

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
