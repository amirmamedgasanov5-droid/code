.class public final Ll0/f;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/l;
.implements Lg1/q;


# instance fields
.field public Y:Lq0/O;

.field public final Z:Lv0/g0;


# direct methods
.method public constructor <init>(Lq0/O;)V
    .locals 2

    invoke-direct {p0}, Lg1/n;-><init>()V

    iput-object p1, p0, Ll0/f;->Y:Lq0/O;

    sget-object p1, Lv0/U;->K:Lv0/U;

    new-instance v0, Lv0/g0;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object v0, p0, Ll0/f;->Z:Lv0/g0;

    new-instance p1, LT/q;

    const/4 v0, 0x4

    invoke-direct {p1, v0, p0}, LT/q;-><init>(ILjava/lang/Object;)V

    sget-object v0, La1/B;->a:La1/j;

    new-instance v0, La1/H;

    invoke-direct {v0, v1, v1, v1, p1}, La1/H;-><init>(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)V

    invoke-virtual {p0, v0}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    return-void
.end method


# virtual methods
.method public final C0(Lg1/j0;)V
    .locals 1

    iget-object v0, p0, Ll0/f;->Z:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method
