.class public final LN2/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# static fields
.field public static final a:LN2/h;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LN2/h;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LN2/h;->a:LN2/h;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 2

    new-instance v0, LN2/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LD4/i;-><init>(LB4/d;)V

    check-cast p1, La1/H;

    invoke-virtual {p1, v0, p2}, La1/H;->k1(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
