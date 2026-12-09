.class public final LX2/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:LL2/j;

.field public final synthetic c:Z

.field public final synthetic d:LU4/w;

.field public final synthetic e:Lv0/Y;

.field public final synthetic f:Lv0/Y;


# direct methods
.method public constructor <init>(ZLL2/j;ZLU4/w;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LX2/O;->a:Z

    iput-object p2, p0, LX2/O;->b:LL2/j;

    iput-boolean p3, p0, LX2/O;->c:Z

    iput-object p4, p0, LX2/O;->d:LU4/w;

    iput-object p5, p0, LX2/O;->e:Lv0/Y;

    iput-object p6, p0, LX2/O;->f:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 9

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-boolean v1, p0, LX2/O;->a:Z

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, LX2/N;

    iget-object v7, p0, LX2/O;->f:Lv0/Y;

    iget-object v6, p0, LX2/O;->e:Lv0/Y;

    iget-object v3, p0, LX2/O;->b:LL2/j;

    iget-boolean v4, p0, LX2/O;->c:Z

    iget-object v5, p0, LX2/O;->d:LU4/w;

    const/4 v8, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, LX2/N;-><init>(LL2/j;ZLU4/w;Lv0/Y;Lv0/Y;LB4/d;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v7, 0xb

    move-object v2, p1

    move-object v4, v1

    move-object v6, p2

    invoke-static/range {v2 .. v7}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_1

    return-object p1

    :cond_1
    return-object v0
.end method
