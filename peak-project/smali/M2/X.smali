.class public final LM2/X;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:LL2/j;

.field public final synthetic b:LR/c;

.field public final synthetic c:LU4/w;

.field public final synthetic d:F

.field public final synthetic e:Lv0/Y;

.field public final synthetic f:Lv0/d0;

.field public final synthetic g:Lv0/Y;

.field public final synthetic h:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LR/c;LU4/w;FLv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/X;->a:LL2/j;

    iput-object p2, p0, LM2/X;->b:LR/c;

    iput-object p3, p0, LM2/X;->c:LU4/w;

    iput p4, p0, LM2/X;->d:F

    iput-object p5, p0, LM2/X;->e:Lv0/Y;

    iput-object p6, p0, LM2/X;->f:Lv0/d0;

    iput-object p7, p0, LM2/X;->g:Lv0/Y;

    iput-object p8, p0, LM2/X;->h:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 11

    new-instance v10, LM2/W;

    iget-object v8, p0, LM2/X;->h:Lv0/Y;

    iget-object v5, p0, LM2/X;->e:Lv0/Y;

    iget-object v7, p0, LM2/X;->g:Lv0/Y;

    iget-object v1, p0, LM2/X;->a:LL2/j;

    iget-object v2, p0, LM2/X;->b:LR/c;

    iget-object v3, p0, LM2/X;->c:LU4/w;

    iget v4, p0, LM2/X;->d:F

    iget-object v6, p0, LM2/X;->f:Lv0/d0;

    const/4 v9, 0x0

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, LM2/W;-><init>(LL2/j;LR/c;LU4/w;FLv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-static {p1, v10, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
