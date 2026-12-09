.class public final LP2/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:F

.field public final synthetic c:LL2/j;

.field public final synthetic d:I

.field public final synthetic e:Lv0/d0;


# direct methods
.method public constructor <init>(ZFLL2/j;ILv0/d0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LP2/z;->a:Z

    iput p2, p0, LP2/z;->b:F

    iput-object p3, p0, LP2/z;->c:LL2/j;

    iput p4, p0, LP2/z;->d:I

    iput-object p5, p0, LP2/z;->e:Lv0/d0;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 8

    new-instance v7, LP2/y;

    iget-object v5, p0, LP2/z;->e:Lv0/d0;

    const/4 v6, 0x0

    iget-boolean v1, p0, LP2/z;->a:Z

    iget v2, p0, LP2/z;->b:F

    iget-object v3, p0, LP2/z;->c:LL2/j;

    iget v4, p0, LP2/z;->d:I

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, LP2/y;-><init>(ZFLL2/j;ILv0/d0;LB4/d;)V

    invoke-static {p1, v7, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
