.class public final LV2/m1;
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

.field public final synthetic g:Lv0/Y;

.field public final synthetic h:LR/c;


# direct methods
.method public constructor <init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LR/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/m1;->a:LL2/j;

    iput-object p2, p0, LV2/m1;->b:LU4/w;

    iput-object p3, p0, LV2/m1;->c:LR/c;

    iput-object p4, p0, LV2/m1;->d:Lv0/Y;

    iput-object p5, p0, LV2/m1;->e:Lv0/Y;

    iput-object p6, p0, LV2/m1;->f:Lv0/Y;

    iput-object p7, p0, LV2/m1;->g:Lv0/Y;

    iput-object p8, p0, LV2/m1;->h:LR/c;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 11

    new-instance v10, LV2/l1;

    iget-object v4, p0, LV2/m1;->d:Lv0/Y;

    iget-object v5, p0, LV2/m1;->e:Lv0/Y;

    iget-object v7, p0, LV2/m1;->g:Lv0/Y;

    iget-object v1, p0, LV2/m1;->a:LL2/j;

    iget-object v2, p0, LV2/m1;->b:LU4/w;

    iget-object v3, p0, LV2/m1;->c:LR/c;

    iget-object v6, p0, LV2/m1;->f:Lv0/Y;

    iget-object v8, p0, LV2/m1;->h:LR/c;

    const/4 v9, 0x0

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, LV2/l1;-><init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LR/c;LB4/d;)V

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/16 v5, 0xb

    move-object v0, p1

    move-object v2, v10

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
