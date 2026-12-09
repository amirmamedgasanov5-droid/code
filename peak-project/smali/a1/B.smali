.class public abstract La1/B;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:La1/j;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, La1/j;

    sget-object v1, Ly4/s;->I:Ly4/s;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, La1/j;-><init>(Ljava/util/List;LT3/h;)V

    sput-object v0, La1/B;->a:La1/j;

    return-void
.end method

.method public static final a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;
    .locals 3

    new-instance v0, Landroidx/compose/ui/input/pointer/SuspendPointerInputElement;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-direct {v0, p1, v2, p2, v1}, Landroidx/compose/ui/input/pointer/SuspendPointerInputElement;-><init>(Ljava/lang/Object;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;I)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method
