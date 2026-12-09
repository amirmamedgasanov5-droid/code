.class public final LX2/q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:LR/c;

.field public final synthetic b:LU4/w;

.field public final synthetic c:F

.field public final synthetic d:Lv0/Y;

.field public final synthetic e:F

.field public final synthetic f:F

.field public final synthetic g:Ljava/lang/Float;

.field public final synthetic h:LL2/j;

.field public final synthetic i:LK4/c;

.field public final synthetic j:Lv0/Y;

.field public final synthetic k:Lv0/Y;

.field public final synthetic l:Lv0/Y;

.field public final synthetic m:Lv0/Y;

.field public final synthetic n:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;LU4/w;FLv0/Y;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/q0;->a:LR/c;

    iput-object p2, p0, LX2/q0;->b:LU4/w;

    iput p3, p0, LX2/q0;->c:F

    iput-object p4, p0, LX2/q0;->d:Lv0/Y;

    iput p5, p0, LX2/q0;->e:F

    iput p6, p0, LX2/q0;->f:F

    iput-object p7, p0, LX2/q0;->g:Ljava/lang/Float;

    iput-object p8, p0, LX2/q0;->h:LL2/j;

    iput-object p9, p0, LX2/q0;->i:LK4/c;

    iput-object p10, p0, LX2/q0;->j:Lv0/Y;

    iput-object p11, p0, LX2/q0;->k:Lv0/Y;

    iput-object p12, p0, LX2/q0;->l:Lv0/Y;

    iput-object p13, p0, LX2/q0;->m:Lv0/Y;

    iput-object p14, p0, LX2/q0;->n:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    new-instance v15, LX2/p0;

    iget-object v14, v0, LX2/q0;->n:Lv0/Y;

    iget-object v5, v0, LX2/q0;->d:Lv0/Y;

    iget-object v13, v0, LX2/q0;->m:Lv0/Y;

    iget-object v2, v0, LX2/q0;->a:LR/c;

    iget-object v3, v0, LX2/q0;->b:LU4/w;

    iget v4, v0, LX2/q0;->c:F

    iget v6, v0, LX2/q0;->e:F

    iget v7, v0, LX2/q0;->f:F

    iget-object v8, v0, LX2/q0;->g:Ljava/lang/Float;

    iget-object v9, v0, LX2/q0;->h:LL2/j;

    iget-object v10, v0, LX2/q0;->i:LK4/c;

    iget-object v11, v0, LX2/q0;->j:Lv0/Y;

    iget-object v12, v0, LX2/q0;->k:Lv0/Y;

    iget-object v1, v0, LX2/q0;->l:Lv0/Y;

    const/16 v16, 0x0

    move-object/from16 v17, v1

    move-object v1, v15

    move-object/from16 v18, v13

    move-object/from16 v13, v17

    move-object/from16 v17, v14

    move-object/from16 v14, v18

    move-object v0, v15

    move-object/from16 v15, v17

    invoke-direct/range {v1 .. v16}, LX2/p0;-><init>(LR/c;LU4/w;FLv0/Y;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static {v1, v0, v2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, LC4/a;->I:LC4/a;

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
