.class public final LM2/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:LL2/j;

.field public final synthetic b:LR/c;

.field public final synthetic c:LU4/w;

.field public final synthetic d:F

.field public final synthetic e:I

.field public final synthetic f:Lv0/Y;

.field public final synthetic g:Lv0/d0;

.field public final synthetic h:Lv0/Y;

.field public final synthetic i:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LR/c;LU4/w;FILv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/H;->a:LL2/j;

    iput-object p2, p0, LM2/H;->b:LR/c;

    iput-object p3, p0, LM2/H;->c:LU4/w;

    iput p4, p0, LM2/H;->d:F

    iput p5, p0, LM2/H;->e:I

    iput-object p6, p0, LM2/H;->f:Lv0/Y;

    iput-object p7, p0, LM2/H;->g:Lv0/d0;

    iput-object p8, p0, LM2/H;->h:Lv0/Y;

    iput-object p9, p0, LM2/H;->i:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 12

    new-instance v11, LM2/G;

    iget-object v9, p0, LM2/H;->i:Lv0/Y;

    iget-object v6, p0, LM2/H;->f:Lv0/Y;

    iget-object v8, p0, LM2/H;->h:Lv0/Y;

    iget-object v1, p0, LM2/H;->a:LL2/j;

    iget-object v2, p0, LM2/H;->b:LR/c;

    iget-object v3, p0, LM2/H;->c:LU4/w;

    iget v4, p0, LM2/H;->d:F

    iget v5, p0, LM2/H;->e:I

    iget-object v7, p0, LM2/H;->g:Lv0/d0;

    const/4 v10, 0x0

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, LM2/G;-><init>(LL2/j;LR/c;LU4/w;FILv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-static {p1, v11, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
