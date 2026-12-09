.class public final LU4/p;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# static fields
.field public static final J:LU4/p;

.field public static final K:LU4/p;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, LU4/p;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LU4/p;-><init>(II)V

    sput-object v0, LU4/p;->J:LU4/p;

    new-instance v0, LU4/p;

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, LU4/p;-><init>(II)V

    sput-object v0, LU4/p;->K:LU4/p;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, LU4/p;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LU4/p;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LB4/i;

    check-cast p2, LB4/g;

    invoke-interface {p1, p2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    check-cast p2, LB4/g;

    return-object p1

    :pswitch_1
    check-cast p1, LB4/i;

    check-cast p2, LB4/g;

    invoke-interface {p1, p2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
