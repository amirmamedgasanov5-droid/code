.class public final LP2/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# static fields
.field public static final a:LP2/e0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LP2/e0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LP2/e0;->a:LP2/e0;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 6

    new-instance v3, LN2/p;

    const/16 v0, 0xd

    invoke-direct {v3, v0}, LN2/p;-><init>(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x7

    move-object v0, p1

    move-object v4, p2

    invoke-static/range {v0 .. v5}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
