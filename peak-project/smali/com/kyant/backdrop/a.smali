.class public abstract Lcom/kyant/backdrop/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LU2/b;

.field public static final b:Lr4/b;

.field public static final c:Lr1/x;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LU2/b;

    const/16 v1, 0x1d

    invoke-direct {v0, v1}, LU2/b;-><init>(I)V

    sput-object v0, Lcom/kyant/backdrop/a;->a:LU2/b;

    new-instance v0, Lr4/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lr4/b;-><init>(I)V

    sput-object v0, Lcom/kyant/backdrop/a;->b:Lr4/b;

    new-instance v0, Lr1/x;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lr1/x;-><init>(I)V

    sput-object v0, Lcom/kyant/backdrop/a;->c:Lr1/x;

    return-void
.end method

.method public static a(LH0/q;Lr4/a;LK4/a;LK4/c;LK4/c;Ls4/b;LK4/c;I)LH0/q;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p7

    sget-object v3, Lcom/kyant/backdrop/a;->a:LU2/b;

    sget-object v4, Lcom/kyant/backdrop/a;->b:Lr4/b;

    and-int/lit8 v5, v2, 0x40

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    move-object v11, v6

    goto :goto_0

    :cond_0
    move-object/from16 v11, p4

    :goto_0
    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_1

    move-object v12, v6

    goto :goto_1

    :cond_1
    move-object/from16 v12, p5

    :goto_1
    sget-object v14, Lcom/kyant/backdrop/a;->c:Lr1/x;

    const-string v2, "<this>"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "backdrop"

    move-object/from16 v5, p1

    invoke-static {v5, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "shape"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "effects"

    move-object/from16 v6, p3

    invoke-static {v6, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Lr4/j;

    invoke-direct {v9, v1}, Lr4/j;-><init>(LK4/a;)V

    sget-object v1, LH0/n;->a:LH0/n;

    if-eqz v11, :cond_2

    invoke-static {v1, v11}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    goto :goto_2

    :cond_2
    move-object v2, v1

    :goto_2
    invoke-interface {v0, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    new-instance v1, Lcom/kyant/backdrop/shadow/ShadowElement;

    invoke-direct {v1, v9, v4}, Lcom/kyant/backdrop/shadow/ShadowElement;-><init>(Lr4/j;LK4/a;)V

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    new-instance v1, Lcom/kyant/backdrop/highlight/HighlightElement;

    invoke-direct {v1, v9, v3}, Lcom/kyant/backdrop/highlight/HighlightElement;-><init>(Lr4/j;LK4/a;)V

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    new-instance v1, Lcom/kyant/backdrop/DrawBackdropElement;

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object v7, v1

    move-object/from16 v8, p1

    move-object/from16 v10, p3

    move-object/from16 v15, p6

    invoke-direct/range {v7 .. v16}, Lcom/kyant/backdrop/DrawBackdropElement;-><init>(Lr4/a;Lr4/j;LK4/c;LK4/c;Ls4/b;LK4/c;LK4/e;LK4/c;LK4/c;)V

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    return-object v0
.end method
