.class public final LU2/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:LU4/w;

.field public final synthetic b:Lv0/Y;

.field public final synthetic c:Lv0/Y;

.field public final synthetic d:Lv0/Y;

.field public final synthetic e:Lv0/Y;

.field public final synthetic f:Lv0/Y;

.field public final synthetic g:Lv0/Y;

.field public final synthetic h:Lv0/Y;

.field public final synthetic i:Lv0/Y;

.field public final synthetic j:Lv0/Y;

.field public final synthetic k:Lv0/Y;

.field public final synthetic l:Lv0/Y;

.field public final synthetic m:Lv0/Y;

.field public final synthetic n:Lv0/d0;

.field public final synthetic o:LR/c;

.field public final synthetic p:LL2/j;


# direct methods
.method public constructor <init>(LU4/w;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;LR/c;LL2/j;)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, LU2/o;->a:LU4/w;

    move-object v1, p2

    iput-object v1, v0, LU2/o;->b:Lv0/Y;

    move-object v1, p3

    iput-object v1, v0, LU2/o;->c:Lv0/Y;

    move-object v1, p4

    iput-object v1, v0, LU2/o;->d:Lv0/Y;

    move-object v1, p5

    iput-object v1, v0, LU2/o;->e:Lv0/Y;

    move-object v1, p6

    iput-object v1, v0, LU2/o;->f:Lv0/Y;

    move-object v1, p7

    iput-object v1, v0, LU2/o;->g:Lv0/Y;

    move-object v1, p8

    iput-object v1, v0, LU2/o;->h:Lv0/Y;

    move-object v1, p9

    iput-object v1, v0, LU2/o;->i:Lv0/Y;

    move-object v1, p10

    iput-object v1, v0, LU2/o;->j:Lv0/Y;

    move-object v1, p11

    iput-object v1, v0, LU2/o;->k:Lv0/Y;

    move-object v1, p12

    iput-object v1, v0, LU2/o;->l:Lv0/Y;

    move-object v1, p13

    iput-object v1, v0, LU2/o;->m:Lv0/Y;

    move-object/from16 v1, p14

    iput-object v1, v0, LU2/o;->n:Lv0/d0;

    move-object/from16 v1, p15

    iput-object v1, v0, LU2/o;->o:LR/c;

    move-object/from16 v1, p16

    iput-object v1, v0, LU2/o;->p:LL2/j;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    const/4 v1, 0x5

    int-to-float v1, v1

    move-object/from16 v2, p1

    check-cast v2, La1/H;

    invoke-virtual {v2}, La1/H;->j()F

    move-result v3

    mul-float v5, v3, v1

    const/16 v1, 0x1e

    int-to-float v1, v1

    invoke-virtual {v2}, La1/H;->j()F

    move-result v3

    mul-float v9, v3, v1

    const/16 v1, 0xe

    int-to-float v1, v1

    invoke-virtual {v2}, La1/H;->j()F

    move-result v3

    mul-float v8, v3, v1

    const/16 v1, 0xdc

    int-to-float v1, v1

    invoke-virtual {v2}, La1/H;->j()F

    move-result v3

    mul-float v7, v3, v1

    new-instance v1, LU2/n;

    move-object v4, v1

    iget-object v3, v0, LU2/o;->p:LL2/j;

    move-object/from16 v24, v3

    const/16 v25, 0x0

    iget-object v6, v0, LU2/o;->a:LU4/w;

    iget-object v10, v0, LU2/o;->b:Lv0/Y;

    iget-object v11, v0, LU2/o;->c:Lv0/Y;

    iget-object v12, v0, LU2/o;->d:Lv0/Y;

    iget-object v13, v0, LU2/o;->e:Lv0/Y;

    iget-object v14, v0, LU2/o;->f:Lv0/Y;

    iget-object v15, v0, LU2/o;->g:Lv0/Y;

    iget-object v3, v0, LU2/o;->h:Lv0/Y;

    move-object/from16 v16, v3

    iget-object v3, v0, LU2/o;->i:Lv0/Y;

    move-object/from16 v17, v3

    iget-object v3, v0, LU2/o;->j:Lv0/Y;

    move-object/from16 v18, v3

    iget-object v3, v0, LU2/o;->k:Lv0/Y;

    move-object/from16 v19, v3

    iget-object v3, v0, LU2/o;->l:Lv0/Y;

    move-object/from16 v20, v3

    iget-object v3, v0, LU2/o;->m:Lv0/Y;

    move-object/from16 v21, v3

    iget-object v3, v0, LU2/o;->n:Lv0/d0;

    move-object/from16 v22, v3

    iget-object v3, v0, LU2/o;->o:LR/c;

    move-object/from16 v23, v3

    invoke-direct/range {v4 .. v25}, LU2/n;-><init>(FLU4/w;FFFLv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;LR/c;LL2/j;LB4/d;)V

    move-object/from16 v3, p2

    invoke-static {v2, v1, v3}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, LC4/a;->I:LC4/a;

    if-ne v1, v2, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
