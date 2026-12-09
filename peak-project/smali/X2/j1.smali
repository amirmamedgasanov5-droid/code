.class public final LX2/j1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:LL2/j;

.field public final synthetic b:LU4/w;

.field public final synthetic c:LR/c;

.field public final synthetic d:Lv0/Y;

.field public final synthetic e:Lv0/Y;

.field public final synthetic f:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/j1;->a:LL2/j;

    iput-object p2, p0, LX2/j1;->b:LU4/w;

    iput-object p3, p0, LX2/j1;->c:LR/c;

    iput-object p4, p0, LX2/j1;->d:Lv0/Y;

    iput-object p5, p0, LX2/j1;->e:Lv0/Y;

    iput-object p6, p0, LX2/j1;->f:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 9

    new-instance v8, LX2/i1;

    iget-object v6, p0, LX2/j1;->f:Lv0/Y;

    iget-object v4, p0, LX2/j1;->d:Lv0/Y;

    iget-object v5, p0, LX2/j1;->e:Lv0/Y;

    iget-object v1, p0, LX2/j1;->a:LL2/j;

    iget-object v2, p0, LX2/j1;->b:LU4/w;

    iget-object v3, p0, LX2/j1;->c:LR/c;

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, LX2/i1;-><init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-static {p1, v8, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
