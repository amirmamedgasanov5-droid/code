.class public final LX2/p1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:LW2/d;

.field public final synthetic c:LY2/i;


# direct methods
.method public constructor <init>(ZLW2/d;LY2/i;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LX2/p1;->a:Z

    iput-object p2, p0, LX2/p1;->b:LW2/d;

    iput-object p3, p0, LX2/p1;->c:LY2/i;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 6

    new-instance v3, LX2/g;

    iget-object v0, p0, LX2/p1;->c:LY2/i;

    iget-boolean v1, p0, LX2/p1;->a:Z

    iget-object v2, p0, LX2/p1;->b:LW2/d;

    invoke-direct {v3, v1, v2, v0}, LX2/g;-><init>(ZLW2/d;LY2/i;)V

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
