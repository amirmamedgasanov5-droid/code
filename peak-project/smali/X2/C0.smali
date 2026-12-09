.class public final LX2/C0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# static fields
.field public static final b:LX2/C0;

.field public static final c:LX2/C0;


# instance fields
.field public final synthetic a:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, LX2/C0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LX2/C0;-><init>(I)V

    sput-object v0, LX2/C0;->b:LX2/C0;

    new-instance v0, LX2/C0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LX2/C0;-><init>(I)V

    sput-object v0, LX2/C0;->c:LX2/C0;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LX2/C0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LX2/C0;->a:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, LX2/z1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LD4/i;-><init>(LB4/d;)V

    check-cast p1, La1/H;

    invoke-virtual {p1, v0, p2}, La1/H;->k1(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p1

    :pswitch_0
    new-instance v0, LX2/B0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LD4/i;-><init>(LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_1

    goto :goto_1

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_1
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
