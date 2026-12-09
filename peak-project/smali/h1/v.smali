.class public final Lh1/v;
.super Landroid/view/ViewGroup;
.source "SourceFile"

# interfaces
.implements Lg1/s0;
.implements Lh1/Q0;
.implements La1/f;
.implements Landroidx/lifecycle/f;
.implements Lg1/q0;


# static fields
.field public static p1:Ljava/lang/Class;

.field public static q1:Ljava/lang/reflect/Method;

.field public static r1:Ljava/lang/reflect/Method;

.field public static final s1:LO/H;

.field public static t1:Lh1/l;

.field public static u1:Ljava/lang/reflect/Method;


# instance fields
.field public A0:J

.field public final B0:[I

.field public final C0:[F

.field public final D0:[F

.field public final E0:[F

.field public F0:J

.field public G0:Z

.field public H0:J

.field public I:J

.field public final I0:Lv0/g0;

.field public final J:Z

.field public final J0:Lv0/E;

.field public final K:Lg1/K;

.field public K0:LK4/c;

.field public final L:Lv0/g0;

.field public final L0:Lh1/i;

.field public final M:Landroid/view/View;

.field public final M0:Lh1/j;

.field public final N:Z

.field public final N0:Lh1/k;

.field public final O:LM0/m;

.field public final O0:Lw1/y;

.field public P:LB4/i;

.field public final P0:Lw1/v;

.field public final Q:LK0/a;

.field public final Q0:Ljava/util/concurrent/atomic/AtomicReference;

.field public final R:Lh1/z0;

.field public final R0:Lh1/o0;

.field public final S:LO0/t;

.field public final S0:Lh1/w0;

.field public final T:Lh1/a0;

.field public final T0:Lv0/g0;

.field public final U:Le1/p;

.field public U0:I

.field public final V:Lg1/I;

.field public final V0:Lv0/g0;

.field public final W:LO/y;

.field public final W0:LW0/b;

.field public final X0:LX0/c;

.field public final Y0:Lf1/c;

.field public final Z0:Lh1/T;

.field public final a0:Lp1/a;

.field public a1:Landroid/view/MotionEvent;

.field public final b0:Lh1/v;

.field public b1:J

.field public final c0:Lo1/q;

.field public final c1:Lo0/p;

.field public final d0:Lh1/B;

.field public final d1:LO/H;

.field public e0:LJ0/d;

.field public e1:F

.field public final f0:Lh1/f;

.field public f1:F

.field public final g0:LO0/f;

.field public final g1:LB/c;

.field public final h0:LI0/k;

.field public final h1:LG1/a;

.field public final i0:Ljava/util/ArrayList;

.field public i1:Z

.field public j0:Ljava/util/ArrayList;

.field public final j1:Lh1/t;

.field public k0:Z

.field public final k1:Lh1/f0;

.field public l0:Z

.field public l1:Z

.field public final m0:La1/g;

.field public final m1:Lh4/c;

.field public final n0:LR0/a;

.field public n1:Landroid/view/View;

.field public o0:LK4/c;

.field public final o1:Lh1/s;

.field public final p0:LI0/a;

.field public final q0:LI0/d;

.field public r0:Z

.field public final s0:Lh1/h;

.field public final t0:Lh1/g;

.field public final u0:Lg1/u0;

.field public v0:Z

.field public w0:Lh1/b0;

.field public x0:LD1/a;

.field public y0:Z

.field public final z0:Lg1/Y;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LO/H;

    invoke-direct {v0}, LO/H;-><init>()V

    sput-object v0, Lh1/v;->s1:LO/H;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;LB4/i;)V
    .locals 20

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    const-string v10, "Autofill service could not be located."

    const-class v11, Landroid/view/autofill/AutofillManager;

    const/4 v12, 0x0

    invoke-direct/range {p0 .. p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v0, v8, Lh1/v;->I:J

    const/4 v13, 0x1

    iput-boolean v13, v8, Lh1/v;->J:Z

    new-instance v0, Lg1/K;

    invoke-direct {v0}, Lg1/K;-><init>()V

    iput-object v0, v8, Lh1/v;->K:Lg1/K;

    invoke-static/range {p1 .. p1}, LO3/w;->a(Landroid/content/Context;)LD1/e;

    move-result-object v0

    sget-object v14, Lv0/U;->L:Lv0/U;

    new-instance v1, Lv0/g0;

    invoke-direct {v1, v0, v14}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object v1, v8, Lh1/v;->L:Lv0/g0;

    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x23

    if-lt v15, v0, :cond_0

    move v7, v13

    goto :goto_0

    :cond_0
    move v7, v12

    :goto_0
    iput-boolean v7, v8, Lh1/v;->N:Z

    new-instance v0, Lo1/d;

    invoke-direct {v0}, LH0/p;-><init>()V

    new-instance v1, Landroidx/compose/ui/semantics/EmptySemanticsElement;

    invoke-direct {v1, v0}, Landroidx/compose/ui/semantics/EmptySemanticsElement;-><init>(Lo1/d;)V

    new-instance v2, Landroidx/compose/ui/platform/AndroidComposeView$bringIntoViewNode$1;

    invoke-direct {v2, v8}, Landroidx/compose/ui/platform/AndroidComposeView$bringIntoViewNode$1;-><init>(Lh1/v;)V

    new-instance v3, LM0/m;

    invoke-direct {v3, v8, v8}, LM0/m;-><init>(Lh1/v;Lh1/v;)V

    iput-object v3, v8, Lh1/v;->O:LM0/m;

    move-object/from16 v3, p2

    iput-object v3, v8, Lh1/v;->P:LB4/i;

    new-instance v3, LK0/a;

    new-instance v4, Lh1/p;

    invoke-direct {v3}, LK0/a;-><init>()V

    iput-object v3, v8, Lh1/v;->Q:LK0/a;

    new-instance v3, Lh1/z0;

    invoke-direct {v3}, Lh1/z0;-><init>()V

    iput-object v3, v8, Lh1/v;->R:Lh1/z0;

    new-instance v3, Lh1/r;

    invoke-direct {v3, v8, v12}, Lh1/r;-><init>(Lh1/v;I)V

    invoke-static {v3}, Landroidx/compose/ui/input/key/a;->a(LK4/c;)LH0/q;

    move-result-object v3

    invoke-static {}, Landroidx/compose/ui/input/rotary/a;->a()LH0/q;

    move-result-object v4

    new-instance v5, LO0/t;

    invoke-direct {v5}, LO0/t;-><init>()V

    iput-object v5, v8, Lh1/v;->S:LO0/t;

    new-instance v5, Lh1/a0;

    invoke-static/range {p1 .. p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v6

    invoke-direct {v5, v6}, Lh1/a0;-><init>(Landroid/view/ViewConfiguration;)V

    iput-object v5, v8, Lh1/v;->T:Lh1/a0;

    new-instance v5, Le1/p;

    invoke-direct {v5}, Le1/p;-><init>()V

    iput-object v5, v8, Lh1/v;->U:Le1/p;

    new-instance v6, Lg1/I;

    const/4 v13, 0x3

    invoke-direct {v6, v13, v12, v12}, Lg1/I;-><init>(IIZ)V

    sget-object v13, Le1/a0;->b:Le1/a0;

    invoke-virtual {v6, v13}, Lg1/I;->e0(Le1/L;)V

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getDensity()LD1/c;

    move-result-object v13

    invoke-virtual {v6, v13}, Lg1/I;->b0(LD1/c;)V

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getViewConfiguration()Lh1/O0;

    move-result-object v13

    invoke-virtual {v6, v13}, Lg1/I;->g0(Lh1/O0;)V

    invoke-static {v5}, Landroidx/compose/ui/layout/b;->b(Le1/p;)LH0/q;

    move-result-object v5

    invoke-interface {v5, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-interface {v1, v4}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-interface {v1, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v3

    check-cast v3, LM0/m;

    iget-object v3, v3, LM0/m;->e:Landroidx/compose/ui/focus/FocusOwnerImpl$modifier$1;

    invoke-interface {v1, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getDragAndDropManager()LK0/a;

    move-result-object v3

    iget-object v3, v3, LK0/a;->c:Landroidx/compose/ui/draganddrop/AndroidDragAndDropManager$modifier$1;

    invoke-interface {v1, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-virtual {v6, v1}, Lg1/I;->f0(LH0/q;)V

    iput-object v6, v8, Lh1/v;->V:Lg1/I;

    sget-object v1, LO/n;->a:LO/y;

    new-instance v1, LO/y;

    invoke-direct {v1}, LO/y;-><init>()V

    iput-object v1, v8, Lh1/v;->W:LO/y;

    new-instance v1, Lp1/a;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getLayoutNodes()LO/y;

    invoke-direct {v1}, Lp1/a;-><init>()V

    iput-object v1, v8, Lh1/v;->a0:Lp1/a;

    iput-object v8, v8, Lh1/v;->b0:Lh1/v;

    new-instance v1, Lo1/q;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getLayoutNodes()LO/y;

    move-result-object v3

    invoke-direct {v1, v2, v0, v3}, Lo1/q;-><init>(Lg1/I;Lo1/d;LO/y;)V

    iput-object v1, v8, Lh1/v;->c0:Lo1/q;

    new-instance v13, Lh1/B;

    invoke-direct {v13, v8}, Lh1/B;-><init>(Lh1/v;)V

    iput-object v13, v8, Lh1/v;->d0:Lh1/B;

    new-instance v6, LJ0/d;

    new-instance v5, LM0/g;

    const-class v3, Lh1/J;

    const-string v4, "getContentCaptureSessionCompat"

    const/4 v1, 0x0

    const-string v16, "getContentCaptureSessionCompat(Landroid/view/View;)Landroidx/compose/ui/platform/coreshims/ContentCaptureSessionCompat;"

    const/16 v17, 0x1

    const/16 v18, 0x4

    move-object v0, v5

    move-object/from16 v2, p0

    move-object v12, v5

    move-object/from16 v5, v16

    move-object/from16 v19, v6

    move/from16 v6, v17

    move/from16 v16, v7

    move/from16 v7, v18

    invoke-direct/range {v0 .. v7}, LM0/g;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-direct {v0, v8, v12}, LJ0/d;-><init>(Lh1/v;LM0/g;)V

    iput-object v0, v8, Lh1/v;->e0:LJ0/d;

    new-instance v0, Lh1/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "accessibility"

    invoke-virtual {v9, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.accessibility.AccessibilityManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/accessibility/AccessibilityManager;

    iput-object v0, v8, Lh1/v;->f0:Lh1/f;

    new-instance v0, LO0/f;

    invoke-direct {v0, v8}, LO0/f;-><init>(Lh1/v;)V

    iput-object v0, v8, Lh1/v;->g0:LO0/f;

    new-instance v0, LI0/k;

    invoke-direct {v0}, LI0/k;-><init>()V

    iput-object v0, v8, Lh1/v;->h0:LI0/k;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v8, Lh1/v;->i0:Ljava/util/ArrayList;

    new-instance v0, La1/g;

    invoke-direct {v0}, La1/g;-><init>()V

    iput-object v0, v8, Lh1/v;->m0:La1/g;

    new-instance v0, LR0/a;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, LR0/a;->b:Ljava/lang/Object;

    new-instance v2, La1/d;

    iget-object v1, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v1, Lg1/f0;->c:Lg1/u;

    invoke-direct {v2, v1}, La1/d;-><init>(Le1/v;)V

    iput-object v2, v0, LR0/a;->c:Ljava/lang/Object;

    new-instance v1, Lh4/c;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, Lh4/c;-><init>(I)V

    iput-object v1, v0, LR0/a;->d:Ljava/lang/Object;

    new-instance v1, Lg1/s;

    invoke-direct {v1}, Lg1/s;-><init>()V

    iput-object v1, v0, LR0/a;->e:Ljava/lang/Object;

    iput-object v0, v8, Lh1/v;->n0:LR0/a;

    sget-object v0, Lh1/o;->J:Lh1/o;

    iput-object v0, v8, Lh1/v;->o0:LK4/c;

    new-instance v0, LI0/a;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getAutofillTree()LI0/k;

    move-result-object v1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v8, v0, LI0/a;->I:Ljava/lang/Object;

    iput-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/autofill/AutofillManager;

    if-eqz v1, :cond_c

    iput-object v1, v0, LI0/a;->K:Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-virtual {v8, v1}, Landroid/view/View;->setImportantForAutofill(I)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getAutofillId()Landroid/view/autofill/AutofillId;

    move-result-object v1

    if-eqz v1, :cond_b

    iput-object v1, v0, LI0/a;->L:Ljava/lang/Object;

    iput-object v0, v8, Lh1/v;->p0:LI0/a;

    invoke-virtual {v9, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/autofill/AutofillManager;

    if-eqz v0, :cond_a

    new-instance v6, LI0/d;

    new-instance v1, Lh4/c;

    const/4 v2, 0x4

    invoke-direct {v1, v2, v0}, Lh4/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    move-object v0, v6

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v5}, LI0/d;-><init>(Lh4/c;Lo1/q;Lh1/v;Lp1/a;Ljava/lang/String;)V

    iput-object v6, v8, Lh1/v;->q0:LI0/d;

    new-instance v0, Lh1/h;

    invoke-direct {v0, v9}, Lh1/h;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lh1/v;->s0:Lh1/h;

    new-instance v0, Lh1/g;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getClipboardManager()Lh1/h;

    move-result-object v1

    invoke-direct {v0, v1}, Lh1/g;-><init>(Lh1/h;)V

    iput-object v0, v8, Lh1/v;->t0:Lh1/g;

    new-instance v0, Lg1/u0;

    new-instance v1, Lh1/r;

    const/4 v2, 0x1

    invoke-direct {v1, v8, v2}, Lh1/r;-><init>(Lh1/v;I)V

    invoke-direct {v0, v1}, Lg1/u0;-><init>(Lh1/r;)V

    iput-object v0, v8, Lh1/v;->u0:Lg1/u0;

    new-instance v0, Lg1/Y;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v1

    invoke-direct {v0, v1}, Lg1/Y;-><init>(Lg1/I;)V

    iput-object v0, v8, Lh1/v;->z0:Lg1/Y;

    const v0, 0x7fffffff

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long v2, v0, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    or-long/2addr v0, v2

    iput-wide v0, v8, Lh1/v;->A0:J

    const/4 v0, 0x0

    filled-new-array {v0, v0}, [I

    move-result-object v1

    iput-object v1, v8, Lh1/v;->B0:[I

    invoke-static {}, LO0/G;->a()[F

    move-result-object v0

    iput-object v0, v8, Lh1/v;->C0:[F

    invoke-static {}, LO0/G;->a()[F

    move-result-object v1

    iput-object v1, v8, Lh1/v;->D0:[F

    invoke-static {}, LO0/G;->a()[F

    move-result-object v1

    iput-object v1, v8, Lh1/v;->E0:[F

    const-wide/16 v1, -0x1

    iput-wide v1, v8, Lh1/v;->F0:J

    const-wide v1, 0x7f8000007f800000L    # 1.404448428688076E306

    iput-wide v1, v8, Lh1/v;->H0:J

    const/4 v1, 0x0

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    iput-object v2, v8, Lh1/v;->I0:Lv0/g0;

    new-instance v2, Lh1/t;

    const/4 v3, 0x1

    invoke-direct {v2, v8, v3}, Lh1/t;-><init>(Lh1/v;I)V

    invoke-static {v2}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v2

    iput-object v2, v8, Lh1/v;->J0:Lv0/E;

    new-instance v2, Lh1/i;

    invoke-direct {v2, v8}, Lh1/i;-><init>(Lh1/v;)V

    iput-object v2, v8, Lh1/v;->L0:Lh1/i;

    new-instance v2, Lh1/j;

    invoke-direct {v2, v8}, Lh1/j;-><init>(Lh1/v;)V

    iput-object v2, v8, Lh1/v;->M0:Lh1/j;

    new-instance v2, Lh1/k;

    invoke-direct {v2, v8}, Lh1/k;-><init>(Lh1/v;)V

    iput-object v2, v8, Lh1/v;->N0:Lh1/k;

    new-instance v2, Lw1/y;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getView()Landroid/view/View;

    move-result-object v3

    invoke-direct {v2, v3, v8}, Lw1/y;-><init>(Landroid/view/View;Lh1/v;)V

    iput-object v2, v8, Lh1/v;->O0:Lw1/y;

    new-instance v3, Lw1/v;

    invoke-direct {v3, v2}, Lw1/v;-><init>(Lw1/p;)V

    iput-object v3, v8, Lh1/v;->P0:Lw1/v;

    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, v8, Lh1/v;->Q0:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v2, Lh1/o0;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getTextInputService()Lw1/v;

    move-result-object v3

    invoke-direct {v2, v3}, Lh1/o0;-><init>(Lw1/v;)V

    iput-object v2, v8, Lh1/v;->R0:Lh1/o0;

    new-instance v2, Lh1/w0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v8, Lh1/v;->S0:Lh1/w0;

    invoke-static/range {p1 .. p1}, LP3/M4;->a(Landroid/content/Context;)Lv1/o;

    move-result-object v2

    new-instance v3, Lv0/g0;

    invoke-direct {v3, v2, v14}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object v3, v8, Lh1/v;->T0:Lv0/g0;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    const/16 v3, 0x1f

    if-lt v15, v3, :cond_1

    invoke-static {v2}, LJ0/b;->a(Landroid/content/res/Configuration;)I

    move-result v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    iput v2, v8, Lh1/v;->U0:I

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v2

    sget-object v4, LD1/m;->I:LD1/m;

    if-eqz v2, :cond_3

    const/4 v5, 0x1

    if-eq v2, v5, :cond_2

    move-object v2, v1

    goto :goto_2

    :cond_2
    sget-object v2, LD1/m;->J:LD1/m;

    goto :goto_2

    :cond_3
    move-object v2, v4

    :goto_2
    if-nez v2, :cond_4

    goto :goto_3

    :cond_4
    move-object v4, v2

    :goto_3
    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    iput-object v2, v8, Lh1/v;->V0:Lv0/g0;

    new-instance v2, LW0/b;

    const/4 v4, 0x0

    invoke-direct {v2, v8, v4}, LW0/b;-><init>(Landroid/view/View;I)V

    iput-object v2, v8, Lh1/v;->W0:LW0/b;

    new-instance v2, LX0/c;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isInTouchMode()Z

    move-result v4

    if-eqz v4, :cond_5

    const/4 v4, 0x1

    goto :goto_4

    :cond_5
    const/4 v4, 0x2

    :goto_4
    invoke-direct {v2, v4}, LX0/c;-><init>(I)V

    iput-object v2, v8, Lh1/v;->X0:LX0/c;

    new-instance v2, Lf1/c;

    invoke-direct {v2, v8}, Lf1/c;-><init>(Lh1/v;)V

    iput-object v2, v8, Lh1/v;->Y0:Lf1/c;

    new-instance v2, Lh1/T;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v4, Li4/b;

    new-instance v5, LH1/G;

    const/16 v6, 0xd

    invoke-direct {v5, v6, v2}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-direct {v4, v5}, Li4/b;-><init>(LH1/G;)V

    iput-object v2, v8, Lh1/v;->Z0:Lh1/T;

    new-instance v2, Lo0/p;

    const/16 v4, 0x1a

    invoke-direct {v2, v4}, Lo0/p;-><init>(I)V

    iput-object v2, v8, Lh1/v;->c1:Lo0/p;

    new-instance v2, LO/H;

    invoke-direct {v2}, LO/H;-><init>()V

    iput-object v2, v8, Lh1/v;->d1:LO/H;

    new-instance v2, LB/c;

    const/4 v4, 0x5

    invoke-direct {v2, v4, v8}, LB/c;-><init>(ILjava/lang/Object;)V

    iput-object v2, v8, Lh1/v;->g1:LB/c;

    new-instance v2, LG1/a;

    const/16 v4, 0x10

    invoke-direct {v2, v4, v8}, LG1/a;-><init>(ILjava/lang/Object;)V

    iput-object v2, v8, Lh1/v;->h1:LG1/a;

    new-instance v2, Lh1/t;

    const/4 v4, 0x0

    invoke-direct {v2, v8, v4}, Lh1/t;-><init>(Lh1/v;I)V

    iput-object v2, v8, Lh1/v;->j1:Lh1/t;

    const/16 v2, 0x1d

    if-ge v15, v2, :cond_6

    new-instance v4, LM1/h;

    invoke-direct {v4, v0}, LM1/h;-><init>([F)V

    goto :goto_5

    :cond_6
    new-instance v4, Lh1/g0;

    invoke-direct {v4}, Lh1/g0;-><init>()V

    :goto_5
    iput-object v4, v8, Lh1/v;->k1:Lh1/f0;

    iget-object v0, v8, Lh1/v;->e0:LJ0/d;

    invoke-virtual {v8, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    const/4 v4, 0x1

    invoke-virtual {v8, v4}, Landroid/view/View;->setFocusable(Z)V

    sget-object v5, Lh1/I;->a:Lh1/I;

    invoke-virtual {v5, v8, v4, v0}, Lh1/I;->a(Landroid/view/View;IZ)V

    invoke-virtual {v8, v4}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {v8, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-static {v8, v13}, LV1/x;->d(Landroid/view/View;LV1/b;)V

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getDragAndDropManager()LK0/a;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v0

    invoke-virtual {v0, v8}, Lg1/I;->b(Lh1/v;)V

    if-lt v15, v2, :cond_7

    sget-object v0, Lh1/D;->a:Lh1/D;

    invoke-virtual {v0, v8}, Lh1/D;->a(Landroid/view/View;)V

    :cond_7
    if-eqz v16, :cond_8

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, 0x1

    invoke-direct {v2, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v4, 0x7f090068

    invoke-virtual {v0, v4, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iput-object v0, v8, Lh1/v;->M:Landroid/view/View;

    const/4 v2, -0x1

    invoke-virtual {v8, v0, v2}, Lh1/v;->addView(Landroid/view/View;I)V

    :cond_8
    if-lt v15, v3, :cond_9

    new-instance v1, Lh4/c;

    const/16 v0, 0x19

    invoke-direct {v1, v0}, Lh4/c;-><init>(I)V

    :cond_9
    iput-object v1, v8, Lh1/v;->m1:Lh4/c;

    new-instance v0, Lh1/s;

    invoke-direct {v0, v8}, Lh1/s;-><init>(Lh1/v;)V

    iput-object v0, v8, Lh1/v;->o1:Lh1/s;

    return-void

    :cond_a
    invoke-static {v10}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v0

    throw v0

    :cond_b
    const-string v0, "Required value was null."

    invoke-static {v0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v0

    throw v0

    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final a(Lh1/v;ILandroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)V
    .locals 2

    iget-object p0, p0, Lh1/v;->d0:Lh1/B;

    iget-object v0, p0, Lh1/B;->G:Ljava/lang/String;

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    iget-object p0, p0, Lh1/B;->E:LO/w;

    invoke-virtual {p0, p1}, LO/w;->d(I)I

    move-result p0

    if-eq p0, v1, :cond_1

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, p3, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lh1/B;->H:Ljava/lang/String;

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lh1/B;->F:LO/w;

    invoke-virtual {p0, p1}, LO/w;->d(I)I

    move-result p0

    if-eq p0, v1, :cond_1

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, p3, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static final synthetic b(Landroid/view/MotionEvent;Lh1/v;)Z
    .locals 0

    invoke-super {p1, p0}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic c(Lh1/v;Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic d(Lh1/v;)Lh1/m;
    .locals 0

    invoke-direct {p0}, Lh1/v;->get_viewTreeOwners()Lh1/m;

    move-result-object p0

    return-object p0
.end method

.method public static e(Landroid/view/ViewGroup;)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Lh1/v;

    if-eqz v3, :cond_0

    check-cast v2, Lh1/v;

    invoke-virtual {v2}, Lh1/v;->v()V

    goto :goto_1

    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2}, Lh1/v;->e(Landroid/view/ViewGroup;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static f(I)J
    .locals 4

    invoke-static {p0}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p0}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p0

    const/16 v1, 0x20

    const/high16 v2, -0x80000000

    const/4 v3, 0x0

    if-eq v0, v2, :cond_2

    if-eqz v0, :cond_1

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v0, v2, :cond_0

    int-to-long v2, p0

    shl-long v0, v2, v1

    :goto_0
    or-long/2addr v0, v2

    goto :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_1
    int-to-long v2, v3

    shl-long v0, v2, v1

    const p0, 0x7fffffff

    :goto_1
    int-to-long v2, p0

    goto :goto_0

    :cond_2
    int-to-long v2, v3

    shl-long v0, v2, v1

    goto :goto_1

    :goto_2
    return-wide v0
.end method

.method public static synthetic getFontLoader$annotations()V
    .locals 0
    .annotation runtime Lx4/a;
    .end annotation

    return-void
.end method

.method public static synthetic getLastMatrixRecalculationAnimationTime$ui_release$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getRoot$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getShowLayoutBounds$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getTextInputService$annotations()V
    .locals 0
    .annotation runtime Lx4/a;
    .end annotation

    return-void
.end method

.method private final get_viewTreeOwners()Lh1/m;
    .locals 1

    iget-object v0, p0, Lh1/v;->I0:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/m;

    return-object v0
.end method

.method public static h(Landroid/view/View;I)Landroid/view/View;
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    if-ge v0, v1, :cond_2

    const-class v0, Landroid/view/View;

    const-string v1, "getAccessibilityViewId"

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1}, Lh1/v;->h(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v2
.end method

.method public static l(Lg1/I;)V
    .locals 3

    invoke-virtual {p0}, Lg1/I;->C()V

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object p0

    iget-object v0, p0, Lx0/b;->I:[Ljava/lang/Object;

    iget p0, p0, Lx0/b;->K:I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_0

    aget-object v2, v0, v1

    check-cast v2, Lg1/I;

    invoke-static {v2}, Lh1/v;->l(Lg1/I;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static n(Landroid/view/MotionEvent;)Z
    .locals 8

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v4, 0x7f800000    # Float.POSITIVE_INFINITY

    if-ge v0, v4, :cond_0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    and-int/2addr v0, v1

    if-ge v0, v4, :cond_0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    and-int/2addr v0, v1

    if-ge v0, v4, :cond_0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    and-int/2addr v0, v1

    if-ge v0, v4, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    move v6, v3

    :goto_1
    if-ge v6, v5, :cond_3

    invoke-virtual {p0, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    and-int/2addr v0, v1

    if-ge v0, v4, :cond_2

    invoke-virtual {p0, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    and-int/2addr v0, v1

    if-ge v0, v4, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-lt v0, v7, :cond_1

    sget-object v0, Lh1/B0;->a:Lh1/B0;

    invoke-virtual {v0, p0, v6}, Lh1/B0;->a(Landroid/view/MotionEvent;I)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    move v0, v2

    goto :goto_3

    :cond_2
    :goto_2
    move v0, v3

    :goto_3
    if-nez v0, :cond_3

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    return v0
.end method

.method private setDensity(LD1/c;)V
    .locals 1

    iget-object v0, p0, Lh1/v;->L:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private setFontFamilyResolver(Lv1/m;)V
    .locals 1

    iget-object v0, p0, Lh1/v;->T0:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private setLayoutDirection(LD1/m;)V
    .locals 1

    iget-object v0, p0, Lh1/v;->V0:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private final set_viewTreeOwners(Lh1/m;)V
    .locals 1

    iget-object v0, p0, Lh1/v;->I0:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final A()V
    .locals 6

    iget-boolean v0, p0, Lh1/v;->G0:Z

    if-nez v0, :cond_1

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lh1/v;->F0:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    iput-wide v0, p0, Lh1/v;->F0:J

    iget-object v0, p0, Lh1/v;->k1:Lh1/f0;

    iget-object v1, p0, Lh1/v;->D0:[F

    invoke-interface {v0, p0, v1}, Lh1/f0;->a(Landroid/view/View;[F)V

    iget-object v0, p0, Lh1/v;->E0:[F

    invoke-static {v1, v0}, Lh1/J;->o([F[F)Z

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v1, p0

    :goto_0
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    move-object v0, v1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lh1/v;->B0:[I

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v2, 0x0

    aget v3, v0, v2

    int-to-float v3, v3

    const/4 v4, 0x1

    aget v5, v0, v4

    int-to-float v5, v5

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    aget v1, v0, v2

    int-to-float v1, v1

    aget v0, v0, v4

    int-to-float v0, v0

    sub-float/2addr v3, v1

    sub-float/2addr v5, v0

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr v0, v4

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    iput-wide v0, p0, Lh1/v;->H0:J

    :cond_1
    return-void
.end method

.method public final B(Landroid/view/MotionEvent;)V
    .locals 9

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lh1/v;->F0:J

    iget-object v0, p0, Lh1/v;->k1:Lh1/f0;

    iget-object v1, p0, Lh1/v;->D0:[F

    invoke-interface {v0, p0, v1}, Lh1/f0;->a(Landroid/view/View;[F)V

    iget-object v0, p0, Lh1/v;->E0:[F

    invoke-static {v1, v0}, Lh1/J;->o([F[F)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v3, v0

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v5, v0

    const/16 v0, 0x20

    shl-long v2, v3, v0

    const-wide v7, 0xffffffffL

    and-long v4, v5, v7

    or-long/2addr v2, v4

    invoke-static {v2, v3, v1}, LO0/G;->b(J[F)J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    shr-long v4, v1, v0

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    and-long/2addr v1, v7

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    sub-float/2addr p1, v1

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v3, p1

    shl-long v0, v1, v0

    and-long v2, v3, v7

    or-long/2addr v0, v2

    iput-wide v0, p0, Lh1/v;->H0:J

    return-void
.end method

.method public final C(LM0/d;LN0/c;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p1, :cond_1

    iget p1, p1, LM0/d;->a:I

    invoke-static {p1}, LM0/f;->D(I)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_1
    const/16 p1, 0x82

    :goto_0
    if-eqz p2, :cond_2

    invoke-static {p2}, LO0/q;->G(LN0/c;)Landroid/graphics/Rect;

    move-result-object p2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1

    :cond_3
    :goto_2
    const/4 p1, 0x1

    return p1
.end method

.method public final D(Lg1/I;)V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->isLayoutRequested()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_5

    if-eqz p1, :cond_2

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lg1/I;->r()Lg1/G;

    move-result-object v0

    sget-object v1, Lg1/G;->I:Lg1/G;

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lh1/v;->y0:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    iget-wide v0, v0, Le1/X;->L:J

    invoke-static {v0, v1}, LD1/a;->f(J)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v0, v1}, LD1/a;->e(J)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p1

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v0

    if-ne p1, v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_3

    :cond_4
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_5
    :goto_3
    return-void
.end method

.method public final E(J)J
    .locals 6

    invoke-virtual {p0}, Lh1/v;->A()V

    const/16 v0, 0x20

    shr-long v1, p1, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    iget-wide v2, p0, Lh1/v;->H0:J

    shr-long/2addr v2, v0

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    sub-float/2addr v1, v2

    const-wide v2, 0xffffffffL

    and-long/2addr p1, v2

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    iget-wide v4, p0, Lh1/v;->H0:J

    and-long/2addr v4, v2

    long-to-int p2, v4

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    sub-float/2addr p1, p2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v4, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long v0, v4, v0

    and-long/2addr p1, v2

    or-long/2addr p1, v0

    iget-object v0, p0, Lh1/v;->E0:[F

    invoke-static {p1, p2, v0}, LO0/G;->b(J[F)J

    move-result-wide p1

    return-wide p1
.end method

.method public final F(Landroid/view/MotionEvent;)I
    .locals 8

    iget-boolean v0, p0, Lh1/v;->l1:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lh1/v;->l1:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v0

    iget-object v2, p0, Lh1/v;->R:Lh1/z0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lh1/S0;->a:Lv0/g0;

    new-instance v3, La1/y;

    invoke-direct {v3, v0}, La1/y;-><init>(I)V

    invoke-virtual {v2, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_0
    iget-object v0, p0, Lh1/v;->m0:La1/g;

    invoke-virtual {v0, p1, p0}, La1/g;->a(Landroid/view/MotionEvent;Lh1/v;)Lo0/p;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lh1/v;->n0:LR0/a;

    if-eqz v2, :cond_7

    iget-object v1, v2, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ltz v5, :cond_3

    :goto_0
    add-int/lit8 v6, v5, -0x1

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, La1/t;

    iget-boolean v7, v7, La1/t;->e:Z

    if-eqz v7, :cond_1

    goto :goto_2

    :cond_1
    if-gez v6, :cond_2

    goto :goto_1

    :cond_2
    move v5, v6

    goto :goto_0

    :cond_3
    :goto_1
    move-object v5, v3

    :goto_2
    check-cast v5, La1/t;

    if-eqz v5, :cond_4

    iget-wide v5, v5, La1/t;->d:J

    iput-wide v5, p0, Lh1/v;->I:J

    :cond_4
    invoke-virtual {p0, p1}, Lh1/v;->o(Landroid/view/MotionEvent;)Z

    move-result v1

    invoke-virtual {v4, v2, p0, v1}, LR0/a;->g(Lo0/p;Lh1/v;Z)I

    move-result v1

    iput-object v3, v2, Lo0/p;->K:Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-eqz v2, :cond_5

    const/4 v3, 0x5

    if-ne v2, v3, :cond_9

    :cond_5
    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iget-object v2, v0, La1/g;->c:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    iget-object v0, v0, La1/g;->b:Landroid/util/SparseLongArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseLongArray;->delete(I)V

    goto :goto_4

    :cond_7
    iget-boolean p1, v4, LR0/a;->a:Z

    if-nez p1, :cond_9

    iget-object p1, v4, LR0/a;->d:Ljava/lang/Object;

    check-cast p1, Lh4/c;

    iget-object p1, p1, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, LO/s;

    iget v0, p1, LO/s;->L:I

    iget-object v2, p1, LO/s;->K:[Ljava/lang/Object;

    move v5, v1

    :goto_3
    if-ge v5, v0, :cond_8

    aput-object v3, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_8
    iput v1, p1, LO/s;->L:I

    iput-boolean v1, p1, LO/s;->I:Z

    iget-object p1, v4, LR0/a;->c:Ljava/lang/Object;

    check-cast p1, La1/d;

    invoke-virtual {p1}, La1/d;->c()V

    :cond_9
    :goto_4
    return v1
.end method

.method public final G(Landroid/view/MotionEvent;IJZ)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v15, 0x1

    const/4 v3, -0x1

    if-eq v2, v15, :cond_1

    const/4 v6, 0x6

    if-eq v2, v6, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    goto :goto_0

    :cond_1
    const/16 v2, 0x9

    if-eq v5, v2, :cond_2

    const/16 v2, 0xa

    if-eq v5, v2, :cond_2

    const/4 v3, 0x0

    :cond_2
    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ltz v3, :cond_3

    move v6, v15

    goto :goto_1

    :cond_3
    const/4 v6, 0x0

    :goto_1
    sub-int v6, v2, v6

    if-nez v6, :cond_4

    return-void

    :cond_4
    new-array v7, v6, [Landroid/view/MotionEvent$PointerProperties;

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v6, :cond_5

    new-instance v8, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v8}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    aput-object v8, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    new-array v8, v6, [Landroid/view/MotionEvent$PointerCoords;

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v6, :cond_6

    new-instance v9, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v9}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    aput-object v9, v8, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_4
    if-ge v2, v6, :cond_9

    if-ltz v3, :cond_8

    if-ge v2, v3, :cond_7

    goto :goto_5

    :cond_7
    move v9, v15

    goto :goto_6

    :cond_8
    :goto_5
    const/4 v9, 0x0

    :goto_6
    add-int/2addr v9, v2

    aget-object v10, v7, v2

    invoke-virtual {v1, v9, v10}, Landroid/view/MotionEvent;->getPointerProperties(ILandroid/view/MotionEvent$PointerProperties;)V

    aget-object v10, v8, v2

    invoke-virtual {v1, v9, v10}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    iget v9, v10, Landroid/view/MotionEvent$PointerCoords;->x:F

    iget v11, v10, Landroid/view/MotionEvent$PointerCoords;->y:F

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v12, v9

    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v4, v9

    const/16 v9, 0x20

    shl-long/2addr v12, v9

    const-wide v16, 0xffffffffL

    and-long v4, v4, v16

    or-long/2addr v4, v12

    invoke-virtual {v0, v4, v5}, Lh1/v;->r(J)J

    move-result-wide v4

    shr-long v12, v4, v9

    long-to-int v9, v12

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    iput v9, v10, Landroid/view/MotionEvent$PointerCoords;->x:F

    and-long v4, v4, v16

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    iput v4, v10, Landroid/view/MotionEvent$PointerCoords;->y:F

    add-int/lit8 v2, v2, 0x1

    move/from16 v5, p2

    goto :goto_4

    :cond_9
    if-eqz p5, :cond_a

    const/4 v10, 0x0

    goto :goto_7

    :cond_a
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v2

    move v10, v2

    :goto_7
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_b

    move-wide/from16 v2, p3

    goto :goto_8

    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v2

    :goto_8
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getXPrecision()F

    move-result v11

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getYPrecision()F

    move-result v12

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEdgeFlags()I

    move-result v14

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v16

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getFlags()I

    move-result v17

    move-wide v1, v2

    move-wide/from16 v3, p3

    move/from16 v5, p2

    move/from16 v15, v16

    move/from16 v16, v17

    invoke-static/range {v1 .. v16}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v1

    iget-object v2, v0, Lh1/v;->m0:La1/g;

    invoke-virtual {v2, v1, v0}, La1/g;->a(Landroid/view/MotionEvent;Lh1/v;)Lo0/p;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v3, v0, Lh1/v;->n0:LR0/a;

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v0, v4}, LR0/a;->g(Lo0/p;Lh1/v;Z)I

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    return-void
.end method

.method public final H(Lo0/d;LD4/c;)V
    .locals 5

    instance-of v0, p2, Lh1/u;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lh1/u;

    iget v1, v0, Lh1/u;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lh1/u;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, Lh1/u;

    invoke-direct {v0, p0, p2}, Lh1/u;-><init>(Lh1/v;LD4/c;)V

    :goto_0
    iget-object p2, v0, Lh1/u;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lh1/u;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v3, :cond_1

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, Lh1/v;->Q0:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v2, Lh1/r;

    const/4 v4, 0x2

    invoke-direct {v2, p0, v4}, Lh1/r;-><init>(Lh1/v;I)V

    iput v3, v0, Lh1/u;->N:I

    new-instance v3, LH0/u;

    const/4 v4, 0x0

    invoke-direct {v3, v2, p2, p1, v4}, LH0/u;-><init>(LK4/c;Ljava/util/concurrent/atomic/AtomicReference;LK4/e;LB4/d;)V

    invoke-static {v3, v0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-void

    :cond_3
    :goto_1
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final I()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lh1/v;->B0:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-wide v2, v0, Lh1/v;->A0:J

    const/16 v4, 0x20

    shr-long v5, v2, v4

    long-to-int v5, v5

    const-wide v6, 0xffffffffL

    and-long/2addr v2, v6

    long-to-int v2, v2

    const/4 v3, 0x0

    aget v8, v1, v3

    const/4 v9, 0x1

    if-ne v5, v8, :cond_0

    aget v10, v1, v9

    if-ne v2, v10, :cond_0

    iget-wide v10, v0, Lh1/v;->F0:J

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-gez v10, :cond_1

    :cond_0
    aget v1, v1, v9

    int-to-long v10, v8

    shl-long/2addr v10, v4

    int-to-long v12, v1

    and-long/2addr v12, v6

    or-long/2addr v10, v12

    iput-wide v10, v0, Lh1/v;->A0:J

    const v1, 0x7fffffff

    if-eq v5, v1, :cond_1

    if-eq v2, v1, :cond_1

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v1

    iget-object v1, v1, Lg1/I;->n0:Lg1/M;

    iget-object v1, v1, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v1}, Lg1/a0;->V0()V

    move v1, v9

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    invoke-virtual/range {p0 .. p0}, Lh1/v;->A()V

    iget-object v2, v0, Lh1/v;->n1:Landroid/view/View;

    if-nez v2, :cond_2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    iput-object v2, v0, Lh1/v;->n1:Landroid/view/View;

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object v5

    iget-wide v10, v0, Lh1/v;->A0:J

    iget-wide v12, v0, Lh1/v;->H0:J

    invoke-static {v12, v13}, LO3/A;->a(J)J

    move-result-wide v12

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v8

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v14, v0, Lh1/v;->D0:[F

    invoke-static {v14}, LP3/g0;->a([F)I

    move-result v15

    and-int/lit8 v15, v15, 0x2

    if-nez v15, :cond_3

    goto :goto_1

    :cond_3
    const/4 v14, 0x0

    :goto_1
    iget-object v15, v5, Lp1/a;->b:Lp1/b;

    iget-wide v6, v15, Lp1/b;->c:J

    invoke-static {v12, v13, v6, v7}, LD1/j;->b(JJ)Z

    move-result v6

    if-nez v6, :cond_4

    iput-wide v12, v15, Lp1/b;->c:J

    move v6, v9

    goto :goto_2

    :cond_4
    move v6, v3

    :goto_2
    iget-wide v12, v15, Lp1/b;->d:J

    invoke-static {v10, v11, v12, v13}, LD1/j;->b(JJ)Z

    move-result v7

    if-nez v7, :cond_5

    iput-wide v10, v15, Lp1/b;->d:J

    move v6, v9

    :cond_5
    if-eqz v14, :cond_6

    move v6, v9

    :cond_6
    int-to-long v7, v8

    shl-long/2addr v7, v4

    int-to-long v10, v2

    const-wide v12, 0xffffffffL

    and-long/2addr v10, v12

    or-long/2addr v7, v10

    iget-wide v10, v15, Lp1/b;->e:J

    cmp-long v2, v7, v10

    if-eqz v2, :cond_7

    iput-wide v7, v15, Lp1/b;->e:J

    move v6, v9

    :cond_7
    if-nez v6, :cond_8

    iget-boolean v2, v5, Lp1/a;->e:Z

    if-eqz v2, :cond_9

    :cond_8
    move v3, v9

    :cond_9
    iput-boolean v3, v5, Lp1/a;->e:Z

    iget-object v2, v0, Lh1/v;->z0:Lg1/Y;

    invoke-virtual {v2, v1}, Lg1/Y;->a(Z)V

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object v1

    invoke-virtual {v1}, Lp1/a;->b()V

    return-void
.end method

.method public final J(F)V
    .locals 2

    iget-boolean v0, p0, Lh1/v;->N:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    iget v0, p0, Lh1/v;->e1:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lh1/v;->e1:F

    cmpl-float v0, p1, v0

    if-lez v0, :cond_3

    :cond_0
    iput p1, p0, Lh1/v;->e1:F

    goto :goto_0

    :cond_1
    cmpg-float v0, p1, v0

    if-gez v0, :cond_3

    iget v0, p0, Lh1/v;->f1:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lh1/v;->f1:F

    cmpg-float v0, p1, v0

    if-gez v0, :cond_3

    :cond_2
    iput p1, p0, Lh1/v;->f1:F

    :cond_3
    :goto_0
    return-void
.end method

.method public final addView(Landroid/view/View;)V
    .locals 1

    const/4 v0, -0x1

    .line 1
    invoke-virtual {p0, p1, v0}, Lh1/v;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public final addView(Landroid/view/View;I)V
    .locals 2

    .line 2
    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    :cond_0
    const/4 v1, 0x1

    .line 3
    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    return-void
.end method

.method public final addView(Landroid/view/View;II)V
    .locals 1

    .line 4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 5
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 6
    iput p3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 p2, 0x1

    const/4 p3, -0x1

    .line 7
    invoke-virtual {p0, p1, p3, v0, p2}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    return-void
.end method

.method public final addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    const/4 v0, 0x1

    .line 8
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    return-void
.end method

.method public final addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, -0x1

    .line 9
    invoke-virtual {p0, p1, v1, p2, v0}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    return-void
.end method

.method public final autofill(Landroid/util/SparseArray;)V
    .locals 7

    const/4 v0, 0x0

    iget-object v1, p0, Lh1/v;->q0:LI0/d;

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_5

    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/autofill/AutofillValue;

    invoke-virtual {v5}, Landroid/view/autofill/AutofillValue;->isText()Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v6, v1, LI0/d;->b:Lo1/q;

    iget-object v6, v6, Lo1/q;->c:LO/y;

    invoke-virtual {v6, v4}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg1/I;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Lg1/I;->w()Lo1/j;

    move-result-object v4

    if-eqz v4, :cond_4

    sget-object v6, Lo1/i;->g:Lo1/w;

    iget-object v4, v4, Lo1/j;->I:LO/L;

    invoke-virtual {v4, v6}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_0

    const/4 v4, 0x0

    :cond_0
    check-cast v4, Lo1/a;

    if-eqz v4, :cond_4

    iget-object v4, v4, Lo1/a;->b:Lx4/c;

    check-cast v4, LK4/c;

    if-eqz v4, :cond_4

    new-instance v6, Lr1/g;

    invoke-virtual {v5}, Landroid/view/autofill/AutofillValue;->getTextValue()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Lr1/g;-><init>(Ljava/lang/String;)V

    invoke-interface {v4, v6}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    invoke-virtual {v5}, Landroid/view/autofill/AutofillValue;->isDate()Z

    move-result v4

    const-string v6, "ComposeAutofillManager"

    if-eqz v4, :cond_2

    const-string v4, "Auto filling Date fields is not yet supported."

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    invoke-virtual {v5}, Landroid/view/autofill/AutofillValue;->isList()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "Auto filling dropdown lists is not yet supported."

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_3
    invoke-virtual {v5}, Landroid/view/autofill/AutofillValue;->isToggle()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "Auto filling toggle fields are not yet supported."

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    iget-object v1, p0, Lh1/v;->p0:LI0/a;

    if-eqz v1, :cond_c

    iget-object v1, v1, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, LI0/k;

    iget-object v2, v1, LI0/k;->a:Ljava/util/LinkedHashMap;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    :goto_2
    if-ge v0, v2, :cond_c

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/autofill/AutofillValue;

    invoke-virtual {v4}, Landroid/view/autofill/AutofillValue;->isText()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-virtual {v4}, Landroid/view/autofill/AutofillValue;->getTextValue()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    iget-object v4, v1, LI0/k;->a:Ljava/util/LinkedHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_7

    goto :goto_3

    :cond_7
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_8
    invoke-virtual {v4}, Landroid/view/autofill/AutofillValue;->isDate()Z

    move-result v3

    if-nez v3, :cond_b

    invoke-virtual {v4}, Landroid/view/autofill/AutofillValue;->isList()Z

    move-result v3

    if-nez v3, :cond_a

    invoke-virtual {v4}, Landroid/view/autofill/AutofillValue;->isToggle()Z

    move-result v3

    if-nez v3, :cond_9

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_9
    new-instance p1, LJ4/a;

    const-string v0, "An operation is not implemented: b/138604541:  Add onFill() callback for toggle"

    invoke-direct {p1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a
    new-instance p1, LJ4/a;

    const-string v0, "An operation is not implemented: b/138604541: Add onFill() callback for list"

    invoke-direct {p1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b
    new-instance p1, LJ4/a;

    const-string v0, "An operation is not implemented: b/138604541: Add onFill() callback for date"

    invoke-direct {p1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c
    :goto_4
    return-void
.end method

.method public final canScrollHorizontally(I)Z
    .locals 4

    const/4 v0, 0x0

    iget-wide v1, p0, Lh1/v;->I:J

    iget-object v3, p0, Lh1/v;->d0:Lh1/B;

    invoke-virtual {v3, v0, p1, v1, v2}, Lh1/B;->h(ZIJ)Z

    move-result p1

    return p1
.end method

.method public final canScrollVertically(I)Z
    .locals 4

    const/4 v0, 0x1

    iget-wide v1, p0, Lh1/v;->I:J

    iget-object v3, p0, Lh1/v;->d0:Lh1/B;

    invoke-virtual {v3, v0, p1, v1, v2}, Lh1/B;->h(ZIJ)Z

    move-result p1

    return p1
.end method

.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 7

    const/4 v0, 0x1

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v1

    invoke-static {v1}, Lh1/v;->l(Lg1/I;)V

    :cond_0
    invoke-virtual {p0, v0}, Lh1/v;->s(Z)V

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v1

    invoke-virtual {v1}, LF0/h;->m()V

    iput-boolean v0, p0, Lh1/v;->k0:Z

    iget-object v1, p0, Lh1/v;->S:LO0/t;

    iget-object v2, v1, LO0/t;->a:LO0/b;

    iget-object v3, v2, LO0/b;->a:Landroid/graphics/Canvas;

    iput-object p1, v2, LO0/b;->a:Landroid/graphics/Canvas;

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Lg1/I;->i(LO0/s;LR0/c;)V

    iget-object v1, v1, LO0/t;->a:LO0/b;

    iput-object v3, v1, LO0/b;->a:Landroid/graphics/Canvas;

    iget-object v1, p0, Lh1/v;->i0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg1/r0;

    check-cast v6, Lh1/v0;

    invoke-virtual {v6}, Lh1/v0;->f()V

    add-int/2addr v4, v0

    goto :goto_0

    :cond_1
    sget v0, Lh1/P0;->I:I

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput-boolean v3, p0, Lh1/v;->k0:Z

    iget-object v0, p0, Lh1/v;->j0:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_2
    iget-boolean v0, p0, Lh1/v;->N:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lh1/v;->e1:F

    invoke-static {p0, v0}, Lh1/d0;->a(Landroid/view/View;F)V

    iget-object v0, p0, Lh1/v;->M:Landroid/view/View;

    if-eqz v0, :cond_4

    iget v1, p0, Lh1/v;->f1:F

    invoke-static {v0, v1}, Lh1/d0;->a(Landroid/view/View;F)V

    iget v1, p0, Lh1/v;->f1:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0}, Landroid/view/View;->getDrawingTime()J

    move-result-wide v1

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    :cond_3
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lh1/v;->e1:F

    iput p1, p0, Lh1/v;->f1:F

    goto :goto_1

    :cond_4
    const-string p1, "frameRateCategoryView"

    invoke-static {p1}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v5

    :cond_5
    :goto_1
    invoke-virtual {p0}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object p1

    invoke-virtual {p1}, Lp1/a;->b()V

    return-void
.end method

.method public final dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 13

    iget-boolean v0, p0, Lh1/v;->i1:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lh1/v;->h1:LG1/a;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-ne v3, v1, :cond_0

    iput-boolean v2, p0, Lh1/v;->i1:Z

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, LG1/a;->run()V

    :cond_1
    :goto_0
    invoke-static {p1}, Lh1/v;->n(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_40

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_21

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x10

    const-string v6, "visitAncestors called on an unattached node"

    if-ne v0, v1, :cond_32

    const/high16 v0, 0x400000

    invoke-virtual {p1, v0}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    const/16 v1, 0x1a

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledVerticalScrollFactor()F

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledHorizontalScrollFactor()F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    new-instance v1, LL0/c;

    const/4 v7, 0x6

    invoke-direct {v1, p0, v7, p1}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    check-cast v0, LM0/m;

    iget-object p1, v0, LM0/m;->d:LM0/h;

    iget-boolean p1, p1, LM0/h;->e:Z

    if-eqz p1, :cond_3

    const-string p1, "FocusRelatedWarning: Dispatching rotary event while the focus system is invalidated."

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto/16 :goto_20

    :cond_3
    iget-object p1, v0, LM0/m;->c:LM0/v;

    invoke-static {p1}, LM0/f;->g(LM0/v;)LM0/v;

    move-result-object p1

    if-eqz p1, :cond_10

    iget-object v0, p1, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_4

    invoke-static {v6}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_4
    iget-object v0, p1, LH0/p;->I:LH0/p;

    invoke-static {p1}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    :goto_1
    if-eqz p1, :cond_f

    iget-object v7, p1, Lg1/I;->m0:Lg1/f0;

    iget-object v7, v7, Lg1/f0;->f:LH0/p;

    iget v7, v7, LH0/p;->L:I

    and-int/lit16 v7, v7, 0x4000

    if-eqz v7, :cond_d

    :goto_2
    if-eqz v0, :cond_d

    iget v7, v0, LH0/p;->K:I

    and-int/lit16 v7, v7, 0x4000

    if-eqz v7, :cond_c

    move-object v7, v0

    move-object v8, v4

    :goto_3
    if-eqz v7, :cond_c

    instance-of v9, v7, Lc1/a;

    if-eqz v9, :cond_5

    goto :goto_6

    :cond_5
    iget v9, v7, LH0/p;->K:I

    and-int/lit16 v9, v9, 0x4000

    if-eqz v9, :cond_b

    instance-of v9, v7, Lg1/n;

    if-eqz v9, :cond_b

    move-object v9, v7

    check-cast v9, Lg1/n;

    iget-object v9, v9, Lg1/n;->X:LH0/p;

    move v10, v2

    :goto_4
    if-eqz v9, :cond_a

    iget v11, v9, LH0/p;->K:I

    and-int/lit16 v11, v11, 0x4000

    if-eqz v11, :cond_9

    add-int/lit8 v10, v10, 0x1

    if-ne v10, v3, :cond_6

    move-object v7, v9

    goto :goto_5

    :cond_6
    if-nez v8, :cond_7

    new-instance v8, Lx0/b;

    new-array v11, v5, [LH0/p;

    invoke-direct {v8, v11}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_7
    if-eqz v7, :cond_8

    invoke-virtual {v8, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v7, v4

    :cond_8
    invoke-virtual {v8, v9}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_9
    :goto_5
    iget-object v9, v9, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_a
    if-ne v10, v3, :cond_b

    goto :goto_3

    :cond_b
    invoke-static {v8}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v7

    goto :goto_3

    :cond_c
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_2

    :cond_d
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p1

    if-eqz p1, :cond_e

    iget-object v0, p1, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_e

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto :goto_1

    :cond_e
    move-object v0, v4

    goto :goto_1

    :cond_f
    move-object v7, v4

    :goto_6
    check-cast v7, Lc1/a;

    goto :goto_7

    :cond_10
    move-object v7, v4

    :goto_7
    if-eqz v7, :cond_3f

    move-object p1, v7

    check-cast p1, LH0/p;

    iget-object v0, p1, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_11

    invoke-static {v6}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_11
    iget-object v0, p1, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {v7}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v6

    move-object v7, v4

    :goto_8
    if-eqz v6, :cond_1d

    iget-object v8, v6, Lg1/I;->m0:Lg1/f0;

    iget-object v8, v8, Lg1/f0;->f:LH0/p;

    iget v8, v8, LH0/p;->L:I

    and-int/lit16 v8, v8, 0x4000

    if-eqz v8, :cond_1b

    :goto_9
    if-eqz v0, :cond_1b

    iget v8, v0, LH0/p;->K:I

    and-int/lit16 v8, v8, 0x4000

    if-eqz v8, :cond_1a

    move-object v8, v0

    move-object v9, v4

    :goto_a
    if-eqz v8, :cond_1a

    instance-of v10, v8, Lc1/a;

    if-eqz v10, :cond_13

    if-nez v7, :cond_12

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    :cond_12
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_13
    iget v10, v8, LH0/p;->K:I

    and-int/lit16 v10, v10, 0x4000

    if-eqz v10, :cond_19

    instance-of v10, v8, Lg1/n;

    if-eqz v10, :cond_19

    move-object v10, v8

    check-cast v10, Lg1/n;

    iget-object v10, v10, Lg1/n;->X:LH0/p;

    move v11, v2

    :goto_b
    if-eqz v10, :cond_18

    iget v12, v10, LH0/p;->K:I

    and-int/lit16 v12, v12, 0x4000

    if-eqz v12, :cond_17

    add-int/lit8 v11, v11, 0x1

    if-ne v11, v3, :cond_14

    move-object v8, v10

    goto :goto_c

    :cond_14
    if-nez v9, :cond_15

    new-instance v9, Lx0/b;

    new-array v12, v5, [LH0/p;

    invoke-direct {v9, v12}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_15
    if-eqz v8, :cond_16

    invoke-virtual {v9, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v8, v4

    :cond_16
    invoke-virtual {v9, v10}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_17
    :goto_c
    iget-object v10, v10, LH0/p;->N:LH0/p;

    goto :goto_b

    :cond_18
    if-ne v11, v3, :cond_19

    goto :goto_a

    :cond_19
    :goto_d
    invoke-static {v9}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v8

    goto :goto_a

    :cond_1a
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_9

    :cond_1b
    invoke-virtual {v6}, Lg1/I;->u()Lg1/I;

    move-result-object v6

    if-eqz v6, :cond_1c

    iget-object v0, v6, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_1c

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto :goto_8

    :cond_1c
    move-object v0, v4

    goto :goto_8

    :cond_1d
    if-eqz v7, :cond_1f

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1f

    :goto_e
    add-int/lit8 v6, v0, -0x1

    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc1/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-gez v6, :cond_1e

    goto :goto_f

    :cond_1e
    move v0, v6

    goto :goto_e

    :cond_1f
    :goto_f
    iget-object v0, p1, LH0/p;->I:LH0/p;

    move-object v6, v4

    :goto_10
    if-eqz v0, :cond_27

    instance-of v8, v0, Lc1/a;

    if-eqz v8, :cond_20

    check-cast v0, Lc1/a;

    goto :goto_13

    :cond_20
    iget v8, v0, LH0/p;->K:I

    and-int/lit16 v8, v8, 0x4000

    if-eqz v8, :cond_26

    instance-of v8, v0, Lg1/n;

    if-eqz v8, :cond_26

    move-object v8, v0

    check-cast v8, Lg1/n;

    iget-object v8, v8, Lg1/n;->X:LH0/p;

    move v9, v2

    :goto_11
    if-eqz v8, :cond_25

    iget v10, v8, LH0/p;->K:I

    and-int/lit16 v10, v10, 0x4000

    if-eqz v10, :cond_24

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v3, :cond_21

    move-object v0, v8

    goto :goto_12

    :cond_21
    if-nez v6, :cond_22

    new-instance v6, Lx0/b;

    new-array v10, v5, [LH0/p;

    invoke-direct {v6, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_22
    if-eqz v0, :cond_23

    invoke-virtual {v6, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v0, v4

    :cond_23
    invoke-virtual {v6, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_24
    :goto_12
    iget-object v8, v8, LH0/p;->N:LH0/p;

    goto :goto_11

    :cond_25
    if-ne v9, v3, :cond_26

    goto :goto_10

    :cond_26
    :goto_13
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v0

    goto :goto_10

    :cond_27
    invoke-virtual {v1}, LL0/c;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_28

    goto/16 :goto_19

    :cond_28
    iget-object p1, p1, LH0/p;->I:LH0/p;

    move-object v0, v4

    :goto_14
    if-eqz p1, :cond_30

    instance-of v1, p1, Lc1/a;

    if-eqz v1, :cond_29

    check-cast p1, Lc1/a;

    goto :goto_17

    :cond_29
    iget v1, p1, LH0/p;->K:I

    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_2f

    instance-of v1, p1, Lg1/n;

    if-eqz v1, :cond_2f

    move-object v1, p1

    check-cast v1, Lg1/n;

    iget-object v1, v1, Lg1/n;->X:LH0/p;

    move v6, v2

    :goto_15
    if-eqz v1, :cond_2e

    iget v8, v1, LH0/p;->K:I

    and-int/lit16 v8, v8, 0x4000

    if-eqz v8, :cond_2d

    add-int/lit8 v6, v6, 0x1

    if-ne v6, v3, :cond_2a

    move-object p1, v1

    goto :goto_16

    :cond_2a
    if-nez v0, :cond_2b

    new-instance v0, Lx0/b;

    new-array v8, v5, [LH0/p;

    invoke-direct {v0, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_2b
    if-eqz p1, :cond_2c

    invoke-virtual {v0, p1}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object p1, v4

    :cond_2c
    invoke-virtual {v0, v1}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_2d
    :goto_16
    iget-object v1, v1, LH0/p;->N:LH0/p;

    goto :goto_15

    :cond_2e
    if-ne v6, v3, :cond_2f

    goto :goto_14

    :cond_2f
    :goto_17
    invoke-static {v0}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object p1

    goto :goto_14

    :cond_30
    if-eqz v7, :cond_3f

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result p1

    move v0, v2

    :goto_18
    if-ge v0, p1, :cond_3f

    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc1/a;

    iget-object v1, v1, Lc1/a;->W:Lh1/o;

    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_31
    invoke-virtual {p0, p1}, Lh1/v;->k(Landroid/view/MotionEvent;)I

    move-result p1

    and-int/2addr p1, v3

    if-eqz p1, :cond_3f

    :goto_19
    move v2, v3

    goto/16 :goto_20

    :cond_32
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v0

    if-nez v0, :cond_3e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    iget-object v1, v0, LM0/m;->d:LM0/h;

    iget-boolean v1, v1, LM0/h;->e:Z

    if-eqz v1, :cond_33

    const-string v0, "FocusRelatedWarning: Dispatching indirect touch event while the focus system is invalidated."

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto/16 :goto_1f

    :cond_33
    iget-object v0, v0, LM0/m;->c:LM0/v;

    invoke-static {v0}, LM0/f;->g(LM0/v;)LM0/v;

    move-result-object v0

    if-eqz v0, :cond_3e

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_34

    invoke-static {v6}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_34
    iget-object v1, v0, LH0/p;->I:LH0/p;

    invoke-static {v0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    :goto_1a
    if-eqz v0, :cond_3e

    iget-object v6, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v6, Lg1/f0;->f:LH0/p;

    iget v6, v6, LH0/p;->L:I

    const/high16 v7, 0x200000

    and-int/2addr v6, v7

    if-eqz v6, :cond_3c

    :goto_1b
    if-eqz v1, :cond_3c

    iget v6, v1, LH0/p;->K:I

    and-int/2addr v6, v7

    if-eqz v6, :cond_3b

    move-object v6, v1

    move-object v8, v4

    :goto_1c
    if-eqz v6, :cond_3b

    iget v9, v6, LH0/p;->K:I

    and-int/2addr v9, v7

    if-eqz v9, :cond_3a

    instance-of v9, v6, Lg1/n;

    if-eqz v9, :cond_3a

    move-object v9, v6

    check-cast v9, Lg1/n;

    iget-object v9, v9, Lg1/n;->X:LH0/p;

    move v10, v2

    :goto_1d
    if-eqz v9, :cond_39

    iget v11, v9, LH0/p;->K:I

    and-int/2addr v11, v7

    if-eqz v11, :cond_38

    add-int/lit8 v10, v10, 0x1

    if-ne v10, v3, :cond_35

    move-object v6, v9

    goto :goto_1e

    :cond_35
    if-nez v8, :cond_36

    new-instance v8, Lx0/b;

    new-array v11, v5, [LH0/p;

    invoke-direct {v8, v11}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_36
    if-eqz v6, :cond_37

    invoke-virtual {v8, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v6, v4

    :cond_37
    invoke-virtual {v8, v9}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_38
    :goto_1e
    iget-object v9, v9, LH0/p;->N:LH0/p;

    goto :goto_1d

    :cond_39
    if-ne v10, v3, :cond_3a

    goto :goto_1c

    :cond_3a
    invoke-static {v8}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v6

    goto :goto_1c

    :cond_3b
    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_1b

    :cond_3c
    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_3d

    iget-object v1, v0, Lg1/I;->m0:Lg1/f0;

    if-eqz v1, :cond_3d

    iget-object v1, v1, Lg1/f0;->e:Lg1/D0;

    goto :goto_1a

    :cond_3d
    move-object v1, v4

    goto :goto_1a

    :cond_3e
    :goto_1f
    invoke-super {p0, p1}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    :cond_3f
    :goto_20
    return v2

    :cond_40
    :goto_21
    invoke-super {p0, p1}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, -0x1

    iget-boolean v3, v0, Lh1/v;->i1:Z

    iget-object v4, v0, Lh1/v;->h1:LG1/a;

    if-eqz v3, :cond_0

    invoke-virtual {v0, v4}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {v4}, LG1/a;->run()V

    :cond_0
    invoke-static/range {p1 .. p1}, Lh1/v;->n(Landroid/view/MotionEvent;)Z

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_13

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_6

    :cond_1
    iget-object v3, v0, Lh1/v;->d0:Lh1/B;

    iget-object v6, v3, Lh1/B;->g:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v6

    if-eqz v6, :cond_2

    move v6, v8

    goto :goto_0

    :cond_2
    move v6, v5

    :goto_0
    const/16 v7, 0xa

    const/4 v9, 0x7

    if-nez v6, :cond_3

    goto/16 :goto_4

    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v6

    const/16 v10, 0x100

    const/16 v11, 0xc

    const/4 v12, 0x0

    const/16 v13, 0x80

    iget-object v14, v3, Lh1/B;->d:Lh1/v;

    const/high16 v15, -0x80000000

    if-eq v6, v9, :cond_7

    const/16 v9, 0x9

    if-eq v6, v9, :cond_7

    if-eq v6, v7, :cond_4

    goto/16 :goto_4

    :cond_4
    iget v2, v3, Lh1/B;->e:I

    if-eq v2, v15, :cond_6

    if-ne v2, v15, :cond_5

    goto/16 :goto_4

    :cond_5
    iput v15, v3, Lh1/B;->e:I

    invoke-static {v3, v15, v13, v12, v11}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    invoke-static {v3, v2, v10, v12, v11}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto/16 :goto_4

    :cond_6
    invoke-virtual {v14}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    goto/16 :goto_4

    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    invoke-virtual {v14, v8}, Lh1/v;->s(Z)V

    new-instance v15, Lg1/s;

    invoke-direct {v15}, Lg1/s;-><init>()V

    invoke-virtual {v14}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v10, v6

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v12, v6

    const/16 v6, 0x20

    shl-long/2addr v10, v6

    const-wide v16, 0xffffffffL

    and-long v12, v12, v16

    or-long/2addr v10, v12

    iget-object v6, v7, Lg1/I;->m0:Lg1/f0;

    iget-object v7, v6, Lg1/f0;->d:Lg1/j0;

    sget-object v12, Lg1/j0;->s0:LO0/M;

    invoke-virtual {v7, v10, v11, v8}, Lg1/j0;->q1(JZ)J

    move-result-wide v18

    iget-object v6, v6, Lg1/f0;->d:Lg1/j0;

    sget-object v17, Lg1/j0;->w0:Lg1/d;

    const/16 v21, 0x1

    const/16 v22, 0x1

    move-object/from16 v16, v6

    move-object/from16 v20, v15

    invoke-virtual/range {v16 .. v22}, Lg1/j0;->y1(Lg1/d;JLg1/s;IZ)V

    invoke-static {v15}, LP3/v5;->c(Ljava/util/List;)I

    move-result v6

    :goto_1
    if-ge v2, v6, :cond_8

    iget-object v7, v15, Lg1/s;->I:LO/H;

    invoke-virtual {v7, v6}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v7

    const-string v10, "null cannot be cast to non-null type androidx.compose.ui.Modifier.Node"

    invoke-static {v7, v10}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, LH0/p;

    invoke-static {v7}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v7

    invoke-virtual {v14}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v10

    invoke-virtual {v10}, Lh1/b0;->getLayoutNodeToHolder()Ljava/util/HashMap;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LG1/n;

    if-eqz v10, :cond_9

    :cond_8
    const/high16 v15, -0x80000000

    goto :goto_3

    :cond_9
    iget-object v10, v7, Lg1/I;->m0:Lg1/f0;

    const/16 v11, 0x8

    invoke-virtual {v10, v11}, Lg1/f0;->d(I)Z

    move-result v10

    if-nez v10, :cond_a

    goto :goto_2

    :cond_a
    iget v10, v7, Lg1/I;->J:I

    invoke-virtual {v3, v10}, Lh1/B;->w(I)I

    move-result v10

    invoke-static {v7, v5}, Lo1/r;->a(Lg1/I;Z)Lo1/o;

    move-result-object v7

    invoke-static {v7}, Lo1/r;->f(Lo1/o;)Z

    move-result v11

    if-nez v11, :cond_b

    goto :goto_2

    :cond_b
    invoke-virtual {v7}, Lo1/o;->k()Lo1/j;

    move-result-object v7

    sget-object v11, Lo1/t;->y:Lo1/w;

    iget-object v7, v7, Lo1/j;->I:LO/L;

    invoke-virtual {v7, v11}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    :goto_2
    add-int/2addr v6, v2

    goto :goto_1

    :cond_c
    move v15, v10

    :goto_3
    invoke-virtual {v14}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    iget v2, v3, Lh1/B;->e:I

    if-ne v2, v15, :cond_d

    goto :goto_4

    :cond_d
    iput v15, v3, Lh1/B;->e:I

    const/16 v6, 0xc

    const/4 v7, 0x0

    const/16 v9, 0x80

    invoke-static {v3, v15, v9, v7, v6}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    const/16 v9, 0x100

    invoke-static {v3, v2, v9, v7, v6}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    :goto_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x7

    if-eq v2, v3, :cond_11

    const/16 v3, 0xa

    if-eq v2, v3, :cond_e

    goto :goto_5

    :cond_e
    invoke-virtual/range {p0 .. p1}, Lh1/v;->o(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_f

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v2

    if-eqz v2, :cond_f

    return v5

    :cond_f
    iget-object v2, v0, Lh1/v;->a1:Landroid/view/MotionEvent;

    if-eqz v2, :cond_10

    invoke-virtual {v2}, Landroid/view/MotionEvent;->recycle()V

    :cond_10
    invoke-static/range {p1 .. p1}, Landroid/view/MotionEvent;->obtainNoHistory(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    iput-object v1, v0, Lh1/v;->a1:Landroid/view/MotionEvent;

    iput-boolean v8, v0, Lh1/v;->i1:Z

    const-wide/16 v1, 0x8

    invoke-virtual {v0, v4, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return v5

    :cond_11
    invoke-virtual/range {p0 .. p1}, Lh1/v;->p(Landroid/view/MotionEvent;)Z

    move-result v2

    if-nez v2, :cond_12

    return v5

    :cond_12
    :goto_5
    invoke-virtual/range {p0 .. p1}, Lh1/v;->k(Landroid/view/MotionEvent;)I

    move-result v1

    and-int/2addr v1, v8

    if-eqz v1, :cond_13

    move v5, v8

    :cond_13
    :goto_6
    return v5
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v0

    iget-object v1, p0, Lh1/v;->R:Lh1/z0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lh1/S0;->a:Lv0/g0;

    new-instance v2, La1/y;

    invoke-direct {v2, v0}, La1/y;-><init>(I)V

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    sget-object v1, LM0/i;->I:LM0/i;

    check-cast v0, LM0/m;

    invoke-virtual {v0, p1, v1}, LM0/m;->d(Landroid/view/KeyEvent;LK4/a;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    new-instance v1, LL0/c;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2, p1}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    check-cast v0, LM0/m;

    invoke-virtual {v0, p1, v1}, LM0/m;->d(Landroid/view/KeyEvent;LK4/a;)Z

    move-result p1

    :goto_1
    return p1
.end method

.method public final dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z
    .locals 10

    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    iget-object v1, v0, LM0/m;->d:LM0/h;

    iget-boolean v1, v1, LM0/h;->e:Z

    if-eqz v1, :cond_0

    const-string v0, "FocusRelatedWarning: Dispatching intercepted soft keyboard event while the focus system is invalidated."

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_0
    iget-object v0, v0, LM0/m;->c:LM0/v;

    invoke-static {v0}, LM0/f;->g(LM0/v;)LM0/v;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_1

    const-string v1, "visitAncestors called on an unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    iget-object v1, v0, LH0/p;->I:LH0/p;

    invoke-static {v0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_b

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->f:LH0/p;

    iget v2, v2, LH0/p;->L:I

    const/high16 v3, 0x20000

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-eqz v2, :cond_9

    :goto_1
    if-eqz v1, :cond_9

    iget v2, v1, LH0/p;->K:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_8

    move-object v2, v1

    move-object v5, v4

    :goto_2
    if-eqz v2, :cond_8

    iget v6, v2, LH0/p;->K:I

    and-int/2addr v6, v3

    if-eqz v6, :cond_7

    instance-of v6, v2, Lg1/n;

    if-eqz v6, :cond_7

    move-object v6, v2

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    const/4 v7, 0x0

    :goto_3
    const/4 v8, 0x1

    if-eqz v6, :cond_6

    iget v9, v6, LH0/p;->K:I

    and-int/2addr v9, v3

    if-eqz v9, :cond_5

    add-int/lit8 v7, v7, 0x1

    if-ne v7, v8, :cond_2

    move-object v2, v6

    goto :goto_4

    :cond_2
    if-nez v5, :cond_3

    new-instance v5, Lx0/b;

    const/16 v8, 0x10

    new-array v8, v8, [LH0/p;

    invoke-direct {v5, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v5, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v2, v4

    :cond_4
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_4
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_6
    if-ne v7, v8, :cond_7

    goto :goto_2

    :cond_7
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v2

    goto :goto_2

    :cond_8
    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_9
    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v1, v0, Lg1/I;->m0:Lg1/f0;

    if-eqz v1, :cond_a

    iget-object v1, v1, Lg1/f0;->e:Lg1/D0;

    goto :goto_0

    :cond_a
    move-object v1, v4

    goto :goto_0

    :cond_b
    :goto_5
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final dispatchProvideStructure(Landroid/view/ViewStructure;)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    sget-object v0, Lh1/C;->a:Lh1/C;

    invoke-virtual {p0}, Lh1/v;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lh1/C;->a(Landroid/view/ViewStructure;Landroid/view/View;)V

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchProvideStructure(Landroid/view/ViewStructure;)V

    :goto_0
    return-void
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    iget-boolean v0, p0, Lh1/v;->i1:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lh1/v;->h1:LG1/a;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v2, p0, Lh1/v;->a1:Landroid/view/MotionEvent;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getSource()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v4

    if-ne v3, v4, :cond_1

    invoke-virtual {v2, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v3

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean v1, p0, Lh1/v;->i1:Z

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {v0}, LG1/a;->run()V

    :cond_2
    :goto_1
    invoke-static {p1}, Lh1/v;->n(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_4

    invoke-virtual {p0, p1}, Lh1/v;->p(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_4

    return v1

    :cond_4
    invoke-virtual {p0, p1}, Lh1/v;->k(Landroid/view/MotionEvent;)I

    move-result p1

    and-int/lit8 v0, p1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_5
    and-int/2addr p1, v2

    if-eqz p1, :cond_6

    move v1, v2

    :cond_6
    :goto_2
    return v1
.end method

.method public final findViewByAccessibilityIdTraversal(I)Landroid/view/View;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_0

    const-class v1, Landroid/view/View;

    const-string v2, "findViewByAccessibilityIdTraversal"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v1, p1, Landroid/view/View;

    if-eqz v1, :cond_1

    check-cast p1, Landroid/view/View;

    move-object v0, p1

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lh1/v;->h(Landroid/view/View;I)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-object v0
.end method

.method public final focusSearch(Landroid/view/View;I)Landroid/view/View;
    .locals 7

    if-eqz p1, :cond_a

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    iget-boolean v0, v0, Lg1/Y;->c:Z

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    sget-object v0, Lh1/s0;->f:LA/g;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v0, Lh1/s0;

    invoke-virtual {v0, p2, p1, p0}, Lh1/s0;->b(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    if-ne p1, p0, :cond_2

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    check-cast v1, LM0/m;

    iget-object v1, v1, LM0/m;->c:LM0/v;

    invoke-static {v1}, LM0/f;->g(LM0/v;)LM0/v;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {v1}, LM0/f;->j(LM0/v;)LN0/c;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    invoke-static {p1, p0}, LM0/f;->d(Landroid/view/View;Lh1/v;)LN0/c;

    move-result-object v1

    goto :goto_1

    :cond_2
    invoke-static {p1, p0}, LM0/f;->d(Landroid/view/View;Lh1/v;)LN0/c;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-static {p2}, LM0/f;->E(I)LM0/d;

    move-result-object v2

    if-eqz v2, :cond_4

    iget v2, v2, LM0/d;->a:I

    goto :goto_2

    :cond_4
    const/4 v2, 0x6

    :goto_2
    new-instance v3, Lkotlin/jvm/internal/u;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v4

    new-instance v5, LZ0/h;

    const/4 v6, 0x4

    invoke-direct {v5, v3, v6}, LZ0/h;-><init>(Lkotlin/jvm/internal/u;I)V

    check-cast v4, LM0/m;

    invoke-virtual {v4, v2, v1, v5}, LM0/m;->e(ILN0/c;LK4/c;)Ljava/lang/Boolean;

    move-result-object v4

    if-nez v4, :cond_5

    goto :goto_4

    :cond_5
    iget-object v4, v3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    if-nez v4, :cond_6

    if-nez v0, :cond_9

    goto :goto_4

    :cond_6
    if-nez v0, :cond_7

    :goto_3
    move-object p1, p0

    goto :goto_4

    :cond_7
    invoke-static {v2}, LM0/f;->o(I)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    goto :goto_4

    :cond_8
    iget-object p1, v3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast p1, LM0/v;

    invoke-static {p1}, LM0/f;->j(LM0/v;)LN0/c;

    move-result-object p1

    invoke-static {v0, p0}, LM0/f;->d(Landroid/view/View;Lh1/v;)LN0/c;

    move-result-object p2

    invoke-static {p1, p2, v1, v2}, LM0/f;->p(LN0/c;LN0/c;LN0/c;I)Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_3

    :cond_9
    move-object p1, v0

    :goto_4
    return-object p1

    :cond_a
    :goto_5
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final g(LK4/e;Lg1/g0;LR0/c;)Lg1/r0;
    .locals 7

    if-eqz p3, :cond_0

    new-instance v6, Lh1/v0;

    const/4 v2, 0x0

    move-object v0, v6

    move-object v1, p3

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lh1/v0;-><init>(LR0/c;LO0/z;Lh1/v;LK4/e;Lg1/g0;)V

    return-object v6

    :cond_0
    iget-object p3, p0, Lh1/v;->c1:Lo0/p;

    iget-object v0, p3, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    iget-object p3, p3, Lo0/p;->J:Ljava/lang/Object;

    check-cast p3, Lx0/b;

    if-eqz v0, :cond_1

    invoke-virtual {p3, v0}, Lx0/b;->k(Ljava/lang/Object;)Z

    :cond_1
    if-nez v0, :cond_0

    :cond_2
    iget v0, p3, Lx0/b;->K:I

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p3, v0}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/Reference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_3
    move-object v0, v1

    :goto_0
    check-cast v0, Lg1/r0;

    if-eqz v0, :cond_7

    move-object p3, v0

    check-cast p3, Lh1/v0;

    iget-object v2, p3, Lh1/v0;->J:LO0/z;

    if-eqz v2, :cond_6

    iget-object v3, p3, Lh1/v0;->I:LR0/c;

    iget-boolean v3, v3, LR0/c;->s:Z

    if-nez v3, :cond_4

    const-string v3, "layer should have been released before reuse"

    invoke-static {v3}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_4
    invoke-interface {v2}, LO0/z;->b()LR0/c;

    move-result-object v2

    iput-object v2, p3, Lh1/v0;->I:LR0/c;

    const/4 v2, 0x0

    iput-boolean v2, p3, Lh1/v0;->O:Z

    iput-object p1, p3, Lh1/v0;->L:LK4/e;

    iput-object p2, p3, Lh1/v0;->M:Lg1/g0;

    iput-boolean v2, p3, Lh1/v0;->Y:Z

    iput-boolean v2, p3, Lh1/v0;->Z:Z

    const/4 p1, 0x1

    iput-boolean p1, p3, Lh1/v0;->a0:Z

    iget-object p1, p3, Lh1/v0;->P:[F

    invoke-static {p1}, LO0/G;->d([F)V

    iget-object p1, p3, Lh1/v0;->Q:[F

    if-eqz p1, :cond_5

    invoke-static {p1}, LO0/G;->d([F)V

    :cond_5
    sget-wide p1, LO0/T;->b:J

    iput-wide p1, p3, Lh1/v0;->W:J

    iput-boolean v2, p3, Lh1/v0;->b0:Z

    const p1, 0x7fffffff

    int-to-long p1, p1

    const/16 v3, 0x20

    shl-long v3, p1, v3

    const-wide v5, 0xffffffffL

    and-long/2addr p1, v5

    or-long/2addr p1, v3

    iput-wide p1, p3, Lh1/v0;->N:J

    iput-object v1, p3, Lh1/v0;->X:LO0/q;

    iput v2, p3, Lh1/v0;->V:I

    return-object v0

    :cond_6
    const-string p1, "currently reuse is only supported when we manage the layer lifecycle"

    invoke-static {p1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p1

    throw p1

    :cond_7
    new-instance p3, Lh1/v0;

    invoke-virtual {p0}, Lh1/v;->getGraphicsContext()LO0/z;

    move-result-object v0

    invoke-interface {v0}, LO0/z;->b()LR0/c;

    move-result-object v1

    invoke-virtual {p0}, Lh1/v;->getGraphicsContext()LO0/z;

    move-result-object v2

    move-object v0, p3

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lh1/v0;-><init>(LR0/c;LO0/z;Lh1/v;LK4/e;Lg1/g0;)V

    return-object p3
.end method

.method public bridge synthetic getAccessibilityManager()Lh1/e;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh1/v;->getAccessibilityManager()Lh1/f;

    move-result-object v0

    return-object v0
.end method

.method public getAccessibilityManager()Lh1/f;
    .locals 1

    .line 2
    iget-object v0, p0, Lh1/v;->f0:Lh1/f;

    return-object v0
.end method

.method public final getAndroidViewsHandler$ui_release()Lh1/b0;
    .locals 2

    iget-object v0, p0, Lh1/v;->w0:Lh1/b0;

    if-nez v0, :cond_0

    new-instance v0, Lh1/b0;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lh1/b0;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lh1/v;->w0:Lh1/b0;

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lh1/v;->addView(Landroid/view/View;I)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_0
    iget-object v0, p0, Lh1/v;->w0:Lh1/b0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-object v0
.end method

.method public getAutofill()LI0/g;
    .locals 1

    iget-object v0, p0, Lh1/v;->p0:LI0/a;

    return-object v0
.end method

.method public getAutofillManager()LI0/j;
    .locals 1

    iget-object v0, p0, Lh1/v;->q0:LI0/d;

    return-object v0
.end method

.method public getAutofillTree()LI0/k;
    .locals 1

    iget-object v0, p0, Lh1/v;->h0:LI0/k;

    return-object v0
.end method

.method public getClipboard()Lh1/g;
    .locals 1

    .line 2
    iget-object v0, p0, Lh1/v;->t0:Lh1/g;

    return-object v0
.end method

.method public bridge synthetic getClipboard()Lh1/i0;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh1/v;->getClipboard()Lh1/g;

    move-result-object v0

    return-object v0
.end method

.method public getClipboardManager()Lh1/h;
    .locals 1

    .line 2
    iget-object v0, p0, Lh1/v;->s0:Lh1/h;

    return-object v0
.end method

.method public bridge synthetic getClipboardManager()Lh1/j0;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh1/v;->getClipboardManager()Lh1/h;

    move-result-object v0

    return-object v0
.end method

.method public final getConfigurationChangeObserver()LK4/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/c;"
        }
    .end annotation

    iget-object v0, p0, Lh1/v;->o0:LK4/c;

    return-object v0
.end method

.method public final getContentCaptureManager$ui_release()LJ0/d;
    .locals 1

    iget-object v0, p0, Lh1/v;->e0:LJ0/d;

    return-object v0
.end method

.method public getCoroutineContext()LB4/i;
    .locals 1

    iget-object v0, p0, Lh1/v;->P:LB4/i;

    return-object v0
.end method

.method public getDensity()LD1/c;
    .locals 1

    iget-object v0, p0, Lh1/v;->L:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/c;

    return-object v0
.end method

.method public getDragAndDropManager()LK0/a;
    .locals 1

    .line 2
    iget-object v0, p0, Lh1/v;->Q:LK0/a;

    return-object v0
.end method

.method public bridge synthetic getDragAndDropManager()LK0/c;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh1/v;->getDragAndDropManager()LK0/a;

    move-result-object v0

    return-object v0
.end method

.method public getEmbeddedViewFocusRect()LN0/c;
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    iget-object v0, v0, LM0/m;->c:LM0/v;

    invoke-static {v0}, LM0/f;->g(LM0/v;)LM0/v;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, LM0/f;->j(LM0/v;)LN0/c;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0, p0}, LM0/f;->d(Landroid/view/View;Lh1/v;)LN0/c;

    move-result-object v1

    :cond_1
    :goto_0
    return-object v1
.end method

.method public getFocusOwner()LM0/j;
    .locals 1

    iget-object v0, p0, Lh1/v;->O:LM0/m;

    return-object v0
.end method

.method public final getFocusedRect(Landroid/graphics/Rect;)V
    .locals 4

    invoke-virtual {p0}, Lh1/v;->getEmbeddedViewFocusRect()LN0/c;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, v0, LN0/c;->a:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p1, Landroid/graphics/Rect;->left:I

    iget v1, v0, LN0/c;->b:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p1, Landroid/graphics/Rect;->top:I

    iget v1, v0, LN0/c;->c:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p1, Landroid/graphics/Rect;->right:I

    iget v0, v0, LN0/c;->d:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    sget-object v1, Lh1/o;->K:Lh1/o;

    check-cast v0, LM0/m;

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, LM0/m;->e(ILN0/c;LK4/c;)Ljava/lang/Boolean;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/high16 v0, -0x80000000

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_1
    invoke-super {p0, p1}, Landroid/view/View;->getFocusedRect(Landroid/graphics/Rect;)V

    :goto_0
    return-void
.end method

.method public getFontFamilyResolver()Lv1/m;
    .locals 1

    iget-object v0, p0, Lh1/v;->T0:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv1/m;

    return-object v0
.end method

.method public getFontLoader()Lv1/l;
    .locals 1

    iget-object v0, p0, Lh1/v;->S0:Lh1/w0;

    return-object v0
.end method

.method public getGraphicsContext()LO0/z;
    .locals 1

    iget-object v0, p0, Lh1/v;->g0:LO0/f;

    return-object v0
.end method

.method public getHapticFeedBack()LW0/a;
    .locals 1

    iget-object v0, p0, Lh1/v;->W0:LW0/b;

    return-object v0
.end method

.method public getHasPendingMeasureOrLayout()Z
    .locals 1

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    iget-object v0, v0, Lg1/Y;->b:LB/d;

    invoke-virtual {v0}, LB/d;->v()Z

    move-result v0

    return v0
.end method

.method public getImportantForAutofill()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getInputModeManager()LX0/b;
    .locals 1

    iget-object v0, p0, Lh1/v;->X0:LX0/c;

    return-object v0
.end method

.method public final getInsetsListener()Le1/p;
    .locals 1

    iget-object v0, p0, Lh1/v;->U:Le1/p;

    return-object v0
.end method

.method public final getLastMatrixRecalculationAnimationTime$ui_release()J
    .locals 2

    iget-wide v0, p0, Lh1/v;->F0:J

    return-wide v0
.end method

.method public getLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, Lh1/v;->V0:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/m;

    return-object v0
.end method

.method public bridge synthetic getLayoutNodes()LO/m;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh1/v;->getLayoutNodes()LO/y;

    move-result-object v0

    return-object v0
.end method

.method public getLayoutNodes()LO/y;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LO/y;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lh1/v;->W:LO/y;

    return-object v0
.end method

.method public getMeasureIteration()J
    .locals 2

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    iget-boolean v1, v0, Lg1/Y;->c:Z

    if-nez v1, :cond_0

    const-string v1, "measureIteration should be only used during the measure/layout pass"

    invoke-static {v1}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_0
    iget-wide v0, v0, Lg1/Y;->g:J

    return-wide v0
.end method

.method public getModifierLocalManager()Lf1/c;
    .locals 1

    iget-object v0, p0, Lh1/v;->Y0:Lf1/c;

    return-object v0
.end method

.method public bridge synthetic getOutOfFrameExecutor()Lg1/q0;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh1/v;->getOutOfFrameExecutor()Lh1/v;

    move-result-object v0

    return-object v0
.end method

.method public getOutOfFrameExecutor()Lh1/v;
    .locals 1

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getPlacementScope()Le1/W;
    .locals 2

    sget v0, Le1/Z;->b:I

    new-instance v0, Le1/I;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Le1/I;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public getPointerIconService()La1/p;
    .locals 1

    iget-object v0, p0, Lh1/v;->o1:Lh1/s;

    return-object v0
.end method

.method public getRectManager()Lp1/a;
    .locals 1

    iget-object v0, p0, Lh1/v;->a0:Lp1/a;

    return-object v0
.end method

.method public getRoot()Lg1/I;
    .locals 1

    iget-object v0, p0, Lh1/v;->V:Lg1/I;

    return-object v0
.end method

.method public getRootForTest()Lg1/z0;
    .locals 1

    iget-object v0, p0, Lh1/v;->b0:Lh1/v;

    return-object v0
.end method

.method public final getScrollCaptureInProgress$ui_release()Z
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lh1/v;->m1:Lh4/c;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    :cond_0
    return v2
.end method

.method public getSemanticsOwner()Lo1/q;
    .locals 1

    iget-object v0, p0, Lh1/v;->c0:Lo1/q;

    return-object v0
.end method

.method public getSharedDrawScope()Lg1/K;
    .locals 1

    iget-object v0, p0, Lh1/v;->K:Lg1/K;

    return-object v0
.end method

.method public getShowLayoutBounds()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    sget-object v0, Lh1/c0;->a:Lh1/c0;

    invoke-virtual {v0, p0}, Lh1/c0;->a(Landroid/view/View;)Z

    move-result v0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lh1/v;->v0:Z

    :goto_0
    return v0
.end method

.method public getSnapshotObserver()Lg1/u0;
    .locals 1

    iget-object v0, p0, Lh1/v;->u0:Lg1/u0;

    return-object v0
.end method

.method public getSoftwareKeyboardController()Lh1/J0;
    .locals 1

    iget-object v0, p0, Lh1/v;->R0:Lh1/o0;

    return-object v0
.end method

.method public getTextInputService()Lw1/v;
    .locals 1

    iget-object v0, p0, Lh1/v;->P0:Lw1/v;

    return-object v0
.end method

.method public getTextToolbar()Lh1/L0;
    .locals 1

    iget-object v0, p0, Lh1/v;->Z0:Lh1/T;

    return-object v0
.end method

.method public final getUncaughtExceptionHandler$ui_release()Lg1/y0;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public getViewConfiguration()Lh1/O0;
    .locals 1

    iget-object v0, p0, Lh1/v;->T:Lh1/a0;

    return-object v0
.end method

.method public final getViewTreeOwners()Lh1/m;
    .locals 1

    iget-object v0, p0, Lh1/v;->J0:Lv0/E;

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/m;

    return-object v0
.end method

.method public getWindowInfo()Lh1/R0;
    .locals 1

    iget-object v0, p0, Lh1/v;->R:Lh1/z0;

    return-object v0
.end method

.method public final get_autofillManager$ui_release()LI0/d;
    .locals 1

    iget-object v0, p0, Lh1/v;->q0:LI0/d;

    return-object v0
.end method

.method public final j(Lg1/I;Z)V
    .locals 1

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    invoke-virtual {v0, p1, p2}, Lg1/Y;->f(Lg1/I;Z)V

    return-void
.end method

.method public final k(Landroid/view/MotionEvent;)I
    .locals 16

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    iget-object v1, v7, Lh1/v;->g1:LB/c;

    invoke-virtual {v7, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v8, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p1}, Lh1/v;->B(Landroid/view/MotionEvent;)V

    const/4 v9, 0x1

    iput-boolean v9, v7, Lh1/v;->G0:Z

    invoke-virtual {v7, v8}, Lh1/v;->s(Z)V

    const-string v1, "AndroidOwner:onTouch"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v10

    iget-object v11, v7, Lh1/v;->a1:Landroid/view/MotionEvent;

    const/4 v12, 0x3

    if-eqz v11, :cond_0

    invoke-virtual {v11, v8}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v1, v12, :cond_0

    move v13, v9

    goto :goto_0

    :cond_0
    move v13, v8

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_e

    :goto_0
    const/16 v14, 0xa

    iget-object v15, v7, Lh1/v;->n0:LR0/a;

    if-eqz v11, :cond_6

    :try_start_2
    invoke-virtual {v11}, Landroid/view/MotionEvent;->getSource()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    if-ne v1, v2, :cond_2

    invoke-virtual {v11, v8}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    invoke-virtual {v0, v8}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v2

    if-eq v1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v1, v8

    goto :goto_2

    :cond_2
    :goto_1
    move v1, v9

    :goto_2
    if-eqz v1, :cond_6

    invoke-virtual {v11}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v11}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eqz v1, :cond_4

    const/4 v2, 0x2

    if-eq v1, v2, :cond_4

    const/4 v2, 0x6

    if-eq v1, v2, :cond_4

    invoke-virtual {v11}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eq v1, v14, :cond_6

    if-eqz v13, :cond_6

    invoke-virtual {v11}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    const/4 v6, 0x1

    const/16 v3, 0xa

    move-object/from16 v1, p0

    move-object v2, v11

    invoke-virtual/range {v1 .. v6}, Lh1/v;->G(Landroid/view/MotionEvent;IJZ)V

    goto :goto_5

    :cond_4
    :goto_3
    iget-boolean v1, v15, LR0/a;->a:Z

    if-nez v1, :cond_6

    iget-object v1, v15, LR0/a;->d:Ljava/lang/Object;

    check-cast v1, Lh4/c;

    iget-object v1, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast v1, LO/s;

    iget v2, v1, LO/s;->L:I

    iget-object v3, v1, LO/s;->K:[Ljava/lang/Object;

    move v4, v8

    :goto_4
    if-ge v4, v2, :cond_5

    const/4 v5, 0x0

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_5
    iput v8, v1, LO/s;->L:I

    iput-boolean v8, v1, LO/s;->I:Z

    iget-object v1, v15, LR0/a;->c:Ljava/lang/Object;

    check-cast v1, La1/d;

    invoke-virtual {v1}, La1/d;->c()V

    :cond_6
    :goto_5
    invoke-virtual {v0, v8}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    if-ne v1, v12, :cond_7

    move v1, v9

    goto :goto_6

    :cond_7
    move v1, v8

    :goto_6
    const/16 v6, 0x9

    if-nez v13, :cond_8

    if-eqz v1, :cond_8

    if-eq v10, v12, :cond_8

    if-eq v10, v6, :cond_8

    invoke-virtual/range {p0 .. p1}, Lh1/v;->o(Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    const/4 v10, 0x1

    const/16 v3, 0x9

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v12, v6

    move v6, v10

    invoke-virtual/range {v1 .. v6}, Lh1/v;->G(Landroid/view/MotionEvent;IJZ)V

    goto :goto_7

    :cond_8
    move v12, v6

    :goto_7
    if-eqz v11, :cond_9

    invoke-virtual {v11}, Landroid/view/MotionEvent;->recycle()V

    :cond_9
    iget-object v1, v7, Lh1/v;->a1:Landroid/view/MotionEvent;

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v14, :cond_14

    iget-object v1, v7, Lh1/v;->a1:Landroid/view/MotionEvent;

    if-eqz v1, :cond_a

    invoke-virtual {v1, v8}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    goto :goto_8

    :cond_a
    const/4 v1, -0x1

    :goto_8
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v3, v7, Lh1/v;->m0:La1/g;

    if-ne v2, v12, :cond_b

    :try_start_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v2

    if-nez v2, :cond_b

    if-ltz v1, :cond_14

    iget-object v2, v3, La1/g;->c:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->delete(I)V

    iget-object v2, v3, La1/g;->b:Landroid/util/SparseLongArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseLongArray;->delete(I)V

    goto/16 :goto_d

    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v2

    if-nez v2, :cond_14

    iget-object v2, v7, Lh1/v;->a1:Landroid/view/MotionEvent;

    const/high16 v4, 0x7fc00000    # Float.NaN

    if-eqz v2, :cond_c

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    goto :goto_9

    :cond_c
    move v2, v4

    :goto_9
    iget-object v5, v7, Lh1/v;->a1:Landroid/view/MotionEvent;

    if-eqz v5, :cond_d

    invoke-virtual {v5}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    :cond_d
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    cmpg-float v2, v2, v5

    if-nez v2, :cond_e

    cmpg-float v2, v4, v6

    if-nez v2, :cond_e

    move v2, v8

    goto :goto_a

    :cond_e
    move v2, v9

    :goto_a
    iget-object v4, v7, Lh1/v;->a1:Landroid/view/MotionEvent;

    if-eqz v4, :cond_f

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    goto :goto_b

    :cond_f
    const-wide/16 v4, -0x1

    :goto_b
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v10

    cmp-long v4, v4, v10

    if-eqz v4, :cond_10

    move v4, v9

    goto :goto_c

    :cond_10
    move v4, v8

    :goto_c
    if-nez v2, :cond_11

    if-eqz v4, :cond_14

    :cond_11
    if-ltz v1, :cond_12

    iget-object v2, v3, La1/g;->c:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->delete(I)V

    iget-object v2, v3, La1/g;->b:Landroid/util/SparseLongArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseLongArray;->delete(I)V

    :cond_12
    iget-object v1, v15, LR0/a;->c:Ljava/lang/Object;

    check-cast v1, La1/d;

    iget-boolean v2, v1, La1/d;->d:Z

    if-eqz v2, :cond_13

    iput-boolean v9, v1, La1/d;->d:Z

    goto :goto_d

    :cond_13
    iget-object v1, v1, La1/d;->g:La1/i;

    iget-object v1, v1, La1/i;->a:Lx0/b;

    invoke-virtual {v1}, Lx0/b;->h()V

    :cond_14
    :goto_d
    invoke-static/range {p1 .. p1}, Landroid/view/MotionEvent;->obtainNoHistory(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    iput-object v1, v7, Lh1/v;->a1:Landroid/view/MotionEvent;

    invoke-virtual/range {p0 .. p1}, Lh1/v;->F(Landroid/view/MotionEvent;)I

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    iput-boolean v8, v7, Lh1/v;->G0:Z

    return v0

    :catchall_1
    move-exception v0

    goto :goto_f

    :goto_e
    :try_start_5
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_f
    iput-boolean v8, v7, Lh1/v;->G0:Z

    throw v0
.end method

.method public final m(Lg1/I;)V
    .locals 3

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lg1/Y;->p(Lg1/I;Z)Z

    invoke-virtual {p1}, Lg1/I;->y()Lx0/b;

    move-result-object p1

    iget-object v0, p1, Lx0/b;->I:[Ljava/lang/Object;

    iget p1, p1, Lx0/b;->K:I

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, v0, v1

    check-cast v2, Lg1/I;

    invoke-virtual {p0, v2}, Lh1/v;->m(Lg1/I;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final o(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v1, 0x0

    cmpg-float v2, v1, v0

    if-gtz v2, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    cmpg-float v0, v1, p1

    if-gtz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final onAttachedToWindow()V
    .locals 6

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_0

    invoke-static {}, Lh1/J;->m()Z

    move-result v1

    invoke-virtual {p0, v1}, Lh1/v;->setShowLayoutBounds(Z)V

    :cond_0
    iget-object v1, p0, Lh1/v;->U:Le1/p;

    invoke-virtual {v1, p0}, Le1/p;->onViewAttachedToWindow(Landroid/view/View;)V

    const/16 v1, 0x1c

    const/4 v2, 0x0

    if-le v0, v1, :cond_6

    sget-object v0, Lh1/v;->t1:Lh1/l;

    if-nez v0, :cond_5

    new-instance v0, Lh1/l;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh1/l;-><init>(I)V

    sput-object v0, Lh1/v;->t1:Lh1/l;

    invoke-static {}, Landroid/os/StrictMode;->getVmPolicy()Landroid/os/StrictMode$VmPolicy;

    move-result-object v1

    :try_start_0
    sget-object v3, Lh1/v;->p1:Ljava/lang/Class;

    if-nez v3, :cond_1

    const-string v3, "android.os.SystemProperties"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lh1/v;->p1:Ljava/lang/Class;

    :cond_1
    sget-object v3, Lh1/v;->r1:Ljava/lang/reflect/Method;

    if-nez v3, :cond_3

    sget-object v3, Landroid/os/StrictMode$VmPolicy;->LAX:Landroid/os/StrictMode$VmPolicy;

    invoke-static {v3}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    sget-object v3, Lh1/v;->p1:Ljava/lang/Class;

    if-eqz v3, :cond_2

    const-string v4, "addChangeCallback"

    const-class v5, Ljava/lang/Runnable;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v2

    :goto_0
    sput-object v3, Lh1/v;->r1:Ljava/lang/reflect/Method;

    :cond_3
    sget-object v3, Lh1/v;->r1:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_4

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    invoke-static {v1}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    :cond_5
    sget-object v0, Lh1/v;->s1:LO/H;

    monitor-enter v0

    :try_start_1
    invoke-virtual {v0, p0}, LO/H;->a(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    goto :goto_1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_6
    :goto_1
    iget-object v0, p0, Lh1/v;->R:Lh1/z0;

    invoke-virtual {p0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-object v0, v0, Lh1/z0;->a:Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lh1/v;->R:Lh1/z0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lh1/v;->R:Lh1/z0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v0

    invoke-virtual {p0, v0}, Lh1/v;->m(Lg1/I;)V

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v0

    invoke-static {v0}, Lh1/v;->l(Lg1/I;)V

    invoke-virtual {p0}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v0

    iget-object v0, v0, Lg1/u0;->a:LF0/z;

    invoke-virtual {v0}, LF0/z;->e()V

    iget-object v0, p0, Lh1/v;->p0:LI0/a;

    if-eqz v0, :cond_7

    sget-object v1, LI0/i;->a:LI0/i;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, LI0/a;->K:Ljava/lang/Object;

    check-cast v0, Landroid/view/autofill/AutofillManager;

    invoke-virtual {v0, v1}, Landroid/view/autofill/AutofillManager;->registerCallback(Landroid/view/autofill/AutofillManager$AutofillCallback;)V

    :cond_7
    invoke-static {p0}, Landroidx/lifecycle/Q;->e(Landroid/view/View;)Landroidx/lifecycle/u;

    move-result-object v0

    invoke-static {p0}, LO3/k;->a(Landroid/view/View;)LA2/f;

    move-result-object v1

    invoke-virtual {p0}, Lh1/v;->getViewTreeOwners()Lh1/m;

    move-result-object v3

    if-eqz v3, :cond_8

    if-eqz v0, :cond_b

    if-eqz v1, :cond_b

    iget-object v4, v3, Lh1/m;->a:Landroidx/lifecycle/u;

    if-ne v0, v4, :cond_8

    if-eq v1, v4, :cond_b

    :cond_8
    if-eqz v0, :cond_12

    if-eqz v1, :cond_11

    if-eqz v3, :cond_9

    iget-object v3, v3, Lh1/m;->a:Landroidx/lifecycle/u;

    invoke-interface {v3}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v3, p0}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    :cond_9
    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v3

    invoke-virtual {v3, p0}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    new-instance v3, Lh1/m;

    invoke-direct {v3, v0, v1}, Lh1/m;-><init>(Landroidx/lifecycle/u;LA2/f;)V

    invoke-direct {p0, v3}, Lh1/v;->set_viewTreeOwners(Lh1/m;)V

    iget-object v0, p0, Lh1/v;->K0:LK4/c;

    if-eqz v0, :cond_a

    invoke-interface {v0, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    iput-object v2, p0, Lh1/v;->K0:LK4/c;

    :cond_b
    iget-object v0, p0, Lh1/v;->X0:LX0/c;

    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, 0x1

    goto :goto_2

    :cond_c
    const/4 v1, 0x2

    :goto_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, LX0/a;

    invoke-direct {v3, v1}, LX0/a;-><init>(I)V

    iget-object v0, v0, LX0/c;->a:Lv0/g0;

    invoke-virtual {v0, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lh1/v;->getViewTreeOwners()Lh1/m;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v0, v0, Lh1/m;->a:Landroidx/lifecycle/u;

    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v2

    :cond_d
    if-eqz v2, :cond_10

    invoke-virtual {v2, p0}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    iget-object v0, p0, Lh1/v;->e0:LJ0/d;

    invoke-virtual {v2, v0}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lh1/v;->L0:Lh1/i;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lh1/v;->M0:Lh1/j;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lh1/v;->N0:Lh1/k;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_e

    sget-object v0, Lh1/G;->a:Lh1/G;

    invoke-virtual {v0, p0}, Lh1/G;->b(Landroid/view/View;)V

    :cond_e
    iget-object v0, p0, Lh1/v;->q0:LI0/d;

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    check-cast v1, LM0/m;

    iget-object v1, v1, LM0/m;->g:LO/H;

    invoke-virtual {v1, v0}, LO/H;->a(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v1

    iget-object v1, v1, Lo1/q;->d:LO/H;

    invoke-virtual {v1, v0}, LO/H;->a(Ljava/lang/Object;)V

    :cond_f
    return-void

    :cond_10
    const-string v0, "No lifecycle owner exists"

    invoke-static {v0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v0

    throw v0

    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Composed into the View which doesn\'t propagateViewTreeSavedStateRegistryOwner!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Composed into the View which doesn\'t propagate ViewTreeLifecycleOwner!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final onCheckIsTextEditor()Z
    .locals 3

    iget-object v0, p0, Lh1/v;->Q0:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH0/t;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, LH0/t;->b:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    check-cast v0, Lh1/S;

    if-nez v0, :cond_1

    iget-object v0, p0, Lh1/v;->O0:Lw1/y;

    iget-boolean v0, v0, Lw1/y;->d:Z

    return v0

    :cond_1
    iget-object v0, v0, Lh1/S;->L:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH0/t;

    if-eqz v0, :cond_2

    iget-object v1, v0, LH0/t;->b:Ljava/lang/Object;

    :cond_2
    check-cast v1, Lh1/x0;

    const/4 v0, 0x0

    if-eqz v1, :cond_3

    iget-boolean v1, v1, Lh1/x0;->e:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-ne v1, v2, :cond_3

    move v0, v2

    :cond_3
    return v0
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 5

    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LO3/w;->a(Landroid/content/Context;)LD1/e;

    move-result-object v0

    invoke-direct {p0, v0}, Lh1/v;->setDensity(LD1/c;)V

    iget-object v0, p0, Lh1/v;->R:Lh1/z0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_0

    invoke-static {p1}, LJ0/b;->a(Landroid/content/res/Configuration;)I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    iget v4, p0, Lh1/v;->U0:I

    if-eq v3, v4, :cond_2

    if-lt v0, v2, :cond_1

    invoke-static {p1}, LJ0/b;->a(Landroid/content/res/Configuration;)I

    move-result v1

    :cond_1
    iput v1, p0, Lh1/v;->U0:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LP3/M4;->a(Landroid/content/Context;)Lv1/o;

    move-result-object v0

    invoke-direct {p0, v0}, Lh1/v;->setFontFamilyResolver(Lv1/m;)V

    :cond_2
    iget-object v0, p0, Lh1/v;->o0:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 14

    const/4 v0, 0x1

    iget-object v1, p0, Lh1/v;->Q0:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LH0/t;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v1, LH0/t;->b:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    check-cast v1, Lh1/S;

    if-nez v1, :cond_1a

    iget-object v1, p0, Lh1/v;->O0:Lw1/y;

    iget-boolean v3, v1, Lw1/y;->d:Z

    if-nez v3, :cond_1

    goto/16 :goto_6

    :cond_1
    iget-object v2, v1, Lw1/y;->h:Lw1/k;

    iget-object v3, v1, Lw1/y;->g:Lw1/u;

    iget v4, v2, Lw1/k;->e:I

    invoke-static {v4, v0}, Lw1/j;->a(II)Z

    move-result v5

    iget-boolean v6, v2, Lw1/k;->a:Z

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x7

    const/4 v10, 0x5

    const/4 v11, 0x6

    const/4 v12, 0x3

    const/4 v13, 0x2

    if-eqz v5, :cond_2

    if-eqz v6, :cond_9

    :goto_1
    move v7, v11

    goto :goto_2

    :cond_2
    invoke-static {v4, v7}, Lw1/j;->a(II)Z

    move-result v5

    if-eqz v5, :cond_3

    move v7, v0

    goto :goto_2

    :cond_3
    invoke-static {v4, v13}, Lw1/j;->a(II)Z

    move-result v5

    if-eqz v5, :cond_4

    move v7, v13

    goto :goto_2

    :cond_4
    invoke-static {v4, v11}, Lw1/j;->a(II)Z

    move-result v5

    if-eqz v5, :cond_5

    move v7, v10

    goto :goto_2

    :cond_5
    invoke-static {v4, v10}, Lw1/j;->a(II)Z

    move-result v5

    if-eqz v5, :cond_6

    move v7, v9

    goto :goto_2

    :cond_6
    invoke-static {v4, v12}, Lw1/j;->a(II)Z

    move-result v5

    if-eqz v5, :cond_7

    move v7, v12

    goto :goto_2

    :cond_7
    invoke-static {v4, v8}, Lw1/j;->a(II)Z

    move-result v5

    if-eqz v5, :cond_8

    move v7, v8

    goto :goto_2

    :cond_8
    invoke-static {v4, v9}, Lw1/j;->a(II)Z

    move-result v4

    if-eqz v4, :cond_19

    goto :goto_1

    :cond_9
    :goto_2
    iput v7, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    iget v4, v2, Lw1/k;->d:I

    invoke-static {v4, v0}, Lw1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_a

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_3

    :cond_a
    invoke-static {v4, v13}, Lw1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_b

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    iget v4, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v5, -0x80000000

    or-int/2addr v4, v5

    iput v4, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_3

    :cond_b
    invoke-static {v4, v12}, Lw1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_c

    iput v13, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_3

    :cond_c
    invoke-static {v4, v8}, Lw1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_d

    iput v12, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_3

    :cond_d
    invoke-static {v4, v10}, Lw1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_e

    const/16 v4, 0x11

    iput v4, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_3

    :cond_e
    invoke-static {v4, v11}, Lw1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_f

    const/16 v4, 0x21

    iput v4, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_3

    :cond_f
    invoke-static {v4, v9}, Lw1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_10

    const/16 v4, 0x81

    iput v4, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_3

    :cond_10
    const/16 v5, 0x8

    invoke-static {v4, v5}, Lw1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_11

    const/16 v4, 0x12

    iput v4, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_3

    :cond_11
    const/16 v5, 0x9

    invoke-static {v4, v5}, Lw1/m;->a(II)Z

    move-result v4

    if-eqz v4, :cond_18

    const/16 v4, 0x2002

    iput v4, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    :goto_3
    if-nez v6, :cond_12

    iget v4, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit8 v5, v4, 0x1

    if-ne v5, v0, :cond_12

    const/high16 v5, 0x20000

    or-int/2addr v4, v5

    iput v4, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    iget v4, v2, Lw1/k;->e:I

    invoke-static {v4, v0}, Lw1/j;->a(II)Z

    move-result v4

    if-eqz v4, :cond_12

    iget v4, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v5, 0x40000000    # 2.0f

    or-int/2addr v4, v5

    iput v4, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    :cond_12
    iget v4, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/2addr v4, v0

    if-ne v4, v0, :cond_16

    iget v4, v2, Lw1/k;->b:I

    invoke-static {v4, v0}, Lw1/l;->a(II)Z

    move-result v0

    if-eqz v0, :cond_13

    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v0, v0, 0x1000

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_4

    :cond_13
    invoke-static {v4, v13}, Lw1/l;->a(II)Z

    move-result v0

    if-eqz v0, :cond_14

    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v0, v0, 0x2000

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_4

    :cond_14
    invoke-static {v4, v12}, Lw1/l;->a(II)Z

    move-result v0

    if-eqz v0, :cond_15

    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v0, v0, 0x4000

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    :cond_15
    :goto_4
    iget-boolean v0, v2, Lw1/k;->c:Z

    if-eqz v0, :cond_16

    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v2, 0x8000

    or-int/2addr v0, v2

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    :cond_16
    iget-wide v4, v3, Lw1/u;->b:J

    sget v0, Lr1/M;->c:I

    const/16 v0, 0x20

    shr-long v6, v4, v0

    long-to-int v0, v6

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    long-to-int v0, v4

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    iget-object v0, v3, Lw1/u;->a:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-static {p1, v0}, LO3/e4;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v2, 0x2000000

    or-int/2addr v0, v2

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    invoke-static {}, Li2/i;->d()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_5

    :cond_17
    invoke-static {}, Li2/i;->a()Li2/i;

    move-result-object v0

    invoke-virtual {v0, p1}, Li2/i;->i(Landroid/view/inputmethod/EditorInfo;)V

    :goto_5
    iget-object p1, v1, Lw1/y;->g:Lw1/u;

    iget-object v0, v1, Lw1/y;->h:Lw1/k;

    iget-boolean v0, v0, Lw1/k;->c:Z

    new-instance v2, Lr/l;

    invoke-direct {v2, v1}, Lr/l;-><init>(Ljava/lang/Object;)V

    new-instance v3, Lw1/q;

    invoke-direct {v3, p1, v2, v0}, Lw1/q;-><init>(Lw1/u;Lr/l;Z)V

    iget-object p1, v1, Lw1/y;->i:Ljava/util/ArrayList;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v2, v3

    :goto_6
    return-object v2

    :cond_18
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid Keyboard Type"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_19
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "invalid ImeAction"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1a
    iget-object v0, v1, Lh1/S;->L:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH0/t;

    if-eqz v0, :cond_1b

    iget-object v0, v0, LH0/t;->b:Ljava/lang/Object;

    goto :goto_7

    :cond_1b
    move-object v0, v2

    :goto_7
    check-cast v0, Lh1/x0;

    if-eqz v0, :cond_1e

    iget-object v1, v0, Lh1/x0;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v3, v0, Lh1/x0;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1c

    monitor-exit v1

    goto :goto_a

    :cond_1c
    :try_start_1
    iget-object v2, v0, Lh1/x0;->a:Lo0/v;

    invoke-virtual {v2, p1}, Lo0/v;->a(Landroid/view/inputmethod/EditorInfo;)Lo0/w;

    move-result-object p1

    new-instance v2, LG1/e;

    const/16 v3, 0x18

    invoke-direct {v2, v3, v0}, LG1/e;-><init>(ILjava/lang/Object;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x22

    if-lt v3, v4, :cond_1d

    new-instance v3, Lw1/o;

    invoke-direct {v3, p1, v2}, Lw1/n;-><init>(Lo0/w;LG1/e;)V

    :goto_8
    move-object v2, v3

    goto :goto_9

    :cond_1d
    new-instance v3, Lw1/n;

    invoke-direct {v3, p1, v2}, Lw1/n;-><init>(Lo0/w;LG1/e;)V

    goto :goto_8

    :goto_9
    iget-object p1, v0, Lh1/x0;->d:Lx0/b;

    new-instance v0, Lg1/I0;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lx0/b;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    goto :goto_a

    :catchall_0
    move-exception p1

    monitor-exit v1

    throw p1

    :cond_1e
    :goto_a
    return-object v2
.end method

.method public final onCreateVirtualViewTranslationRequests([J[ILjava/util/function/Consumer;)V
    .locals 10

    iget-object p2, p0, Lh1/v;->e0:LJ0/d;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-wide v2, p1, v1

    invoke-virtual {p2}, LJ0/d;->d()LO/m;

    move-result-object v4

    long-to-int v2, v2

    invoke-virtual {v4, v2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo1/p;

    if-eqz v2, :cond_2

    iget-object v2, v2, Lo1/p;->a:Lo1/o;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, LJ0/b;->s()V

    iget-object v3, p2, LJ0/d;->I:Lh1/v;

    invoke-virtual {v3}, Landroid/view/View;->getAutofillId()Landroid/view/autofill/AutofillId;

    move-result-object v3

    iget v4, v2, Lo1/o;->g:I

    int-to-long v4, v4

    invoke-static {v3, v4, v5}, LJ0/b;->n(Landroid/view/autofill/AutofillId;J)Landroid/view/translation/ViewTranslationRequest$Builder;

    move-result-object v3

    sget-object v4, Lo1/t;->z:Lo1/w;

    iget-object v2, v2, Lo1/o;->d:Lo1/j;

    iget-object v2, v2, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    :cond_1
    move-object v4, v2

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v5, "\n"

    const/4 v6, 0x0

    const/16 v9, 0x3e

    invoke-static/range {v4 .. v9}, LF1/a;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v4, Lr1/g;

    invoke-direct {v4, v2}, Lr1/g;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, LJ0/b;->l(Lr1/g;)Landroid/view/translation/TranslationRequestValue;

    move-result-object v2

    invoke-static {v3, v2}, LJ0/b;->C(Landroid/view/translation/ViewTranslationRequest$Builder;Landroid/view/translation/TranslationRequestValue;)V

    invoke-static {v3}, LJ0/b;->o(Landroid/view/translation/ViewTranslationRequest$Builder;)Landroid/view/translation/ViewTranslationRequest;

    move-result-object v2

    invoke-interface {p3, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 4

    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    iget-object v0, p0, Lh1/v;->U:Le1/p;

    invoke-virtual {v0, p0}, Le1/p;->onViewDetachedFromWindow(Landroid/view/View;)V

    iget-boolean v0, p0, Lh1/v;->N:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lh1/v;->M:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const-string v0, "frameRateCategoryView"

    invoke-static {v0}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-le v0, v2, :cond_2

    sget-object v2, Lh1/v;->s1:LO/H;

    monitor-enter v2

    :try_start_0
    invoke-virtual {v2, p0}, LO/H;->i(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_2
    :goto_1
    invoke-virtual {p0}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v2

    iget-object v2, v2, Lg1/u0;->a:LF0/z;

    iget-object v3, v2, LF0/z;->h:LC/e;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, LC/e;->e()V

    :cond_3
    invoke-virtual {v2}, LF0/z;->a()V

    iget-object v2, p0, Lh1/v;->R:Lh1/z0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lh1/v;->getViewTreeOwners()Lh1/m;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v1, v2, Lh1/m;->a:Landroidx/lifecycle/u;

    invoke-interface {v1}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v1

    :cond_4
    if-eqz v1, :cond_8

    iget-object v2, p0, Lh1/v;->e0:LJ0/d;

    invoke-virtual {v1, v2}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    invoke-virtual {v1, p0}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    iget-object v1, p0, Lh1/v;->p0:LI0/a;

    if-eqz v1, :cond_5

    sget-object v2, LI0/i;->a:LI0/i;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, LI0/a;->K:Ljava/lang/Object;

    check-cast v1, Landroid/view/autofill/AutofillManager;

    invoke-virtual {v1, v2}, Landroid/view/autofill/AutofillManager;->unregisterCallback(Landroid/view/autofill/AutofillManager$AutofillCallback;)V

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iget-object v2, p0, Lh1/v;->L0:Lh1/i;

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iget-object v2, p0, Lh1/v;->M0:Lh1/j;

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iget-object v2, p0, Lh1/v;->N0:Lh1/k;

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->removeOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_6

    sget-object v0, Lh1/G;->a:Lh1/G;

    invoke-virtual {v0, p0}, Lh1/G;->a(Landroid/view/View;)V

    :cond_6
    iget-object v0, p0, Lh1/v;->q0:LI0/d;

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v1

    iget-object v1, v1, Lo1/q;->d:LO/H;

    invoke-virtual {v1, v0}, LO/H;->i(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    check-cast v1, LM0/m;

    iget-object v1, v1, LM0/m;->g:LO/H;

    invoke-virtual {v1, v0}, LO/H;->i(Ljava/lang/Object;)Z

    :cond_7
    return-void

    :cond_8
    const-string v0, "No lifecycle owner exists"

    invoke-static {v0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v0

    throw v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    return-void
.end method

.method public final onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object p1

    check-cast p1, LM0/m;

    iget-object p1, p1, LM0/m;->c:LM0/v;

    const/4 p2, 0x1

    invoke-static {p1, p2}, LM0/f;->e(LM0/v;Z)Z

    :cond_0
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lh1/v;->F0:J

    iget-object p1, p0, Lh1/v;->j1:Lh1/t;

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    invoke-virtual {v0, p1}, Lg1/Y;->j(Lh1/t;)Z

    const/4 p1, 0x0

    iput-object p1, p0, Lh1/v;->x0:LD1/a;

    invoke-virtual {p0}, Lh1/v;->I()V

    iget-object p1, p0, Lh1/v;->w0:Lh1/b0;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object p1

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2, p4, p5}, Landroid/view/View;->layout(IIII)V

    :cond_0
    return-void
.end method

.method public final onMeasure(II)V
    .locals 8

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    const-string v1, "AndroidOwner:onMeasure"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v1

    invoke-virtual {p0, v1}, Lh1/v;->m(Lg1/I;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto/16 :goto_2

    :cond_0
    :goto_0
    invoke-static {p1}, Lh1/v;->f(I)J

    move-result-wide v1

    const/16 p1, 0x20

    ushr-long v3, v1, p1

    long-to-int v3, v3

    const-wide v4, 0xffffffffL

    and-long/2addr v1, v4

    long-to-int v1, v1

    invoke-static {p2}, Lh1/v;->f(I)J

    move-result-wide v6

    ushr-long p1, v6, p1

    long-to-int p1, p1

    and-long/2addr v4, v6

    long-to-int p2, v4

    invoke-static {v3, v1, p1, p2}, LO3/x;->a(IIII)J

    move-result-wide p1

    iget-object v1, p0, Lh1/v;->x0:LD1/a;

    if-nez v1, :cond_1

    new-instance v1, LD1/a;

    invoke-direct {v1, p1, p2}, LD1/a;-><init>(J)V

    iput-object v1, p0, Lh1/v;->x0:LD1/a;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lh1/v;->y0:Z

    goto :goto_1

    :cond_1
    iget-wide v1, v1, LD1/a;->a:J

    invoke-static {v1, v2, p1, p2}, LD1/a;->b(JJ)Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, 0x1

    iput-boolean v1, p0, Lh1/v;->y0:Z

    :cond_2
    :goto_1
    invoke-virtual {v0, p1, p2}, Lg1/Y;->q(J)V

    invoke-virtual {v0}, Lg1/Y;->l()V

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object p1

    iget-object p1, p1, Lg1/I;->n0:Lg1/M;

    iget-object p1, p1, Lg1/M;->p:Lg1/a0;

    iget p1, p1, Le1/X;->I:I

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object p2

    iget-object p2, p2, Lg1/I;->n0:Lg1/M;

    iget-object p2, p2, Lg1/M;->p:Lg1/a0;

    iget p2, p2, Le1/X;->J:I

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    iget-object p1, p0, Lh1/v;->w0:Lh1/b0;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object p1

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object p2

    iget-object p2, p2, Lg1/I;->n0:Lg1/M;

    iget-object p2, p2, Lg1/M;->p:Lg1/a0;

    iget p2, p2, Le1/X;->I:I

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v1

    iget-object v1, v1, Lg1/I;->n0:Lg1/M;

    iget-object v1, v1, Lg1/M;->p:Lg1/a0;

    iget v1, v1, Le1/X;->J:I

    invoke-static {v1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :goto_2
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1
.end method

.method public final onProvideAutofillVirtualStructure(Landroid/view/ViewStructure;I)V
    .locals 11

    const/4 p2, 0x1

    if-eqz p1, :cond_9

    iget-object v0, p0, Lh1/v;->q0:LI0/d;

    if-eqz v0, :cond_5

    iget-object v1, v0, LI0/d;->b:Lo1/q;

    iget-object v1, v1, Lo1/q;->a:Lg1/I;

    iget-object v2, v0, LI0/d;->g:Landroid/view/autofill/AutofillId;

    iget-object v3, v0, LI0/d;->e:Ljava/lang/String;

    iget-object v0, v0, LI0/d;->d:Lp1/a;

    invoke-static {p1, v1, v2, v3, v0}, LO3/B2;->a(Landroid/view/ViewStructure;Lg1/I;Landroid/view/autofill/AutofillId;Ljava/lang/String;Lp1/a;)V

    sget-object v4, LO/Q;->a:[Ljava/lang/Object;

    new-instance v4, LO/H;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, LO/H;-><init>(I)V

    invoke-virtual {v4, v1}, LO/H;->a(Ljava/lang/Object;)V

    invoke-virtual {v4, p1}, LO/H;->a(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {v4}, LO/H;->h()Z

    move-result v1

    if-eqz v1, :cond_5

    iget v1, v4, LO/H;->b:I

    sub-int/2addr v1, p2

    invoke-virtual {v4, v1}, LO/H;->j(I)Ljava/lang/Object;

    move-result-object v1

    const-string v5, "null cannot be cast to non-null type android.view.ViewStructure"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/ViewStructure;

    iget v5, v4, LO/H;->b:I

    sub-int/2addr v5, p2

    invoke-virtual {v4, v5}, LO/H;->j(I)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type androidx.compose.ui.semantics.SemanticsInfo"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lg1/I;

    invoke-virtual {v5}, Lg1/I;->n()Ljava/util/List;

    move-result-object v5

    check-cast v5, LO/F;

    iget-object v6, v5, LO/F;->J:Ljava/lang/Object;

    check-cast v6, Lx0/b;

    iget v6, v6, Lx0/b;->K:I

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_0

    invoke-virtual {v5, v7}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lg1/I;

    iget-boolean v9, v8, Lg1/I;->x0:Z

    if-nez v9, :cond_4

    invoke-virtual {v8}, Lg1/I;->H()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-virtual {v8}, Lg1/I;->I()Z

    move-result v9

    if-nez v9, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v8}, Lg1/I;->w()Lo1/j;

    move-result-object v9

    if-eqz v9, :cond_3

    sget-object v10, Lo1/i;->g:Lo1/w;

    iget-object v9, v9, Lo1/j;->I:LO/L;

    invoke-virtual {v9, v10}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    sget-object v10, Lo1/t;->p:Lo1/w;

    invoke-virtual {v9, v10}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    sget-object v10, Lo1/t;->q:Lo1/w;

    invoke-virtual {v9, v10}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    :cond_2
    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->addChildCount(I)I

    move-result v9

    invoke-virtual {v1, v9}, Landroid/view/ViewStructure;->newChild(I)Landroid/view/ViewStructure;

    move-result-object v9

    invoke-static {v9, v8, v2, v3, v0}, LO3/B2;->a(Landroid/view/ViewStructure;Lg1/I;Landroid/view/autofill/AutofillId;Ljava/lang/String;Lp1/a;)V

    invoke-virtual {v4, v8}, LO/H;->a(Ljava/lang/Object;)V

    invoke-virtual {v4, v9}, LO/H;->a(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v4, v8}, LO/H;->a(Ljava/lang/Object;)V

    invoke-virtual {v4, v1}, LO/H;->a(Ljava/lang/Object;)V

    :cond_4
    :goto_1
    add-int/2addr v7, p2

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lh1/v;->p0:LI0/a;

    if-eqz v0, :cond_9

    iget-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, LI0/k;

    iget-object v2, v1, LI0/k;->a:Ljava/util/LinkedHashMap;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_2

    :cond_6
    iget-object v1, v1, LI0/k;->a:Ljava/util/LinkedHashMap;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/ViewStructure;->addChildCount(I)I

    move-result v2

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_2

    :cond_7
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_8

    invoke-virtual {p1, v2}, Landroid/view/ViewStructure;->newChild(I)Landroid/view/ViewStructure;

    move-result-object p1

    iget-object v1, v0, LI0/a;->L:Ljava/lang/Object;

    check-cast v1, Landroid/view/autofill/AutofillId;

    invoke-virtual {p1, v1, v3}, Landroid/view/ViewStructure;->setAutofillId(Landroid/view/autofill/AutofillId;I)V

    iget-object v0, v0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v3, v0, v1, v1}, Landroid/view/ViewStructure;->setId(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewStructure;->setAutofillType(I)V

    throw v1

    :cond_8
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_9
    :goto_2
    return-void
.end method

.method public final onResolvePointerIcon(Landroid/view/MotionEvent;I)Landroid/view/PointerIcon;
    .locals 2

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v0

    const/16 v1, 0x2002

    invoke-virtual {p1, v1}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v1

    if-nez v1, :cond_2

    const/16 v1, 0x4002

    invoke-virtual {p1, v1}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    :cond_0
    invoke-virtual {p0}, Lh1/v;->getPointerIconService()La1/p;

    move-result-object v0

    check-cast v0, Lh1/s;

    iget-object v0, v0, Lh1/s;->a:La1/o;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p2, v0, La1/a;

    if-eqz p2, :cond_1

    check-cast v0, La1/a;

    iget p2, v0, La1/a;->b:I

    invoke-static {p1, p2}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/16 p2, 0x3e8

    invoke-static {p1, p2}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object p1

    :goto_0
    return-object p1

    :cond_2
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onResolvePointerIcon(Landroid/view/MotionEvent;I)Landroid/view/PointerIcon;

    move-result-object p1

    return-object p1
.end method

.method public final onResume(Landroidx/lifecycle/u;)V
    .locals 1

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-ge p1, v0, :cond_0

    invoke-static {}, Lh1/J;->m()Z

    move-result p1

    invoke-virtual {p0, p1}, Lh1/v;->setShowLayoutBounds(Z)V

    :cond_0
    return-void
.end method

.method public final onRtlPropertiesChanged(I)V
    .locals 2

    iget-boolean v0, p0, Lh1/v;->J:Z

    if-eqz v0, :cond_3

    sget-object v0, LD1/m;->I:LD1/m;

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    sget-object p1, LD1/m;->J:LD1/m;

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, p1

    :goto_1
    invoke-direct {p0, v0}, Lh1/v;->setLayoutDirection(LD1/m;)V

    :cond_3
    return-void
.end method

.method public final onScrollCaptureSearch(Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer;)V
    .locals 15

    move-object v6, p0

    const/4 v7, 0x1

    const/4 v0, 0x0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_2

    iget-object v4, v6, Lh1/v;->m1:Lh4/c;

    if-eqz v4, :cond_2

    invoke-virtual {p0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v1

    invoke-virtual {p0}, Lh1/v;->getCoroutineContext()LB4/i;

    move-result-object v2

    new-instance v3, Lx0/b;

    const/16 v5, 0x10

    new-array v5, v5, [Ln1/l;

    invoke-direct {v3, v5}, Lx0/b;-><init>([Ljava/lang/Object;)V

    invoke-virtual {v1}, Lo1/q;->a()Lo1/o;

    move-result-object v1

    new-instance v5, Ln1/k;

    const-class v11, Lx0/b;

    const-string v13, "add"

    const/4 v9, 0x1

    const-string v14, "add(Ljava/lang/Object;)Z"

    const/16 v10, 0x8

    move-object v8, v5

    move-object v12, v3

    invoke-direct/range {v8 .. v14}, Lkotlin/jvm/internal/a;-><init>(IILjava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v0, v5}, LP3/W;->a(Lo1/o;ILn1/k;)V

    const/4 v1, 0x2

    new-array v1, v1, [LK4/c;

    sget-object v5, Ln1/d;->K:Ln1/d;

    aput-object v5, v1, v0

    sget-object v5, Ln1/d;->L:Ln1/d;

    aput-object v5, v1, v7

    invoke-static {v1}, LO3/l;->a([LK4/c;)LA4/a;

    move-result-object v1

    iget-object v5, v3, Lx0/b;->I:[Ljava/lang/Object;

    iget v8, v3, Lx0/b;->K:I

    invoke-static {v5, v1, v0, v8}, Ly4/k;->r([Ljava/lang/Object;Ljava/util/Comparator;II)V

    iget v0, v3, Lx0/b;->K:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    sub-int/2addr v0, v7

    iget-object v1, v3, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v0, v1, v0

    :goto_0
    move-object v8, v0

    check-cast v8, Ln1/l;

    if-nez v8, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v2}, LU4/y;->a(LB4/i;)LZ4/d;

    move-result-object v3

    new-instance v9, Ln1/f;

    iget-object v1, v8, Ln1/l;->a:Lo1/o;

    iget-object v10, v8, Ln1/l;->c:LD1/k;

    move-object v0, v9

    move-object v2, v10

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Ln1/f;-><init>(Lo1/o;LD1/k;LZ4/d;Lh4/c;Lh1/v;)V

    iget-object v0, v8, Ln1/l;->d:Lg1/j0;

    invoke-static {v0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v1

    invoke-interface {v1, v0, v7}, Le1/v;->g0(Le1/v;Z)LN0/c;

    move-result-object v0

    iget v1, v10, LD1/k;->a:I

    int-to-long v1, v1

    const/16 v3, 0x20

    shl-long/2addr v1, v3

    iget v4, v10, LD1/k;->b:I

    int-to-long v4, v4

    const-wide v7, 0xffffffffL

    and-long/2addr v4, v7

    or-long/2addr v1, v4

    invoke-static {v0}, LO3/B;->a(LN0/c;)LD1/k;

    move-result-object v0

    invoke-static {v0}, LO0/q;->F(LD1/k;)Landroid/graphics/Rect;

    move-result-object v0

    new-instance v4, Landroid/graphics/Point;

    shr-long v11, v1, v3

    long-to-int v3, v11

    and-long/2addr v1, v7

    long-to-int v1, v1

    invoke-direct {v4, v3, v1}, Landroid/graphics/Point;-><init>(II)V

    invoke-static {p0, v0, v4, v9}, LJ0/b;->h(Lh1/v;Landroid/graphics/Rect;Landroid/graphics/Point;Landroid/view/ScrollCaptureCallback;)Landroid/view/ScrollCaptureTarget;

    move-result-object v0

    invoke-static {v10}, LO0/q;->F(LD1/k;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-static {v0, v1}, LJ0/b;->x(Landroid/view/ScrollCaptureTarget;Landroid/graphics/Rect;)V

    move-object/from16 v1, p3

    invoke-interface {v1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final onVirtualViewTranslationResponses(Landroid/util/LongSparseArray;)V
    .locals 3

    iget-object v0, p0, Lh1/v;->e0:LJ0/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-ge v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0, p1}, LO3/G2;->a(LJ0/d;Landroid/util/LongSparseArray;)V

    goto :goto_0

    :cond_1
    new-instance v1, LH/e;

    const/4 v2, 0x4

    invoke-direct {v1, v0, v2, p1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, v0, LJ0/d;->I:Lh1/v;

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lh1/v;->R:Lh1/z0;

    iget-object v1, v1, Lh1/z0;->a:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lh1/v;->l1:Z

    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-ge p1, v0, :cond_0

    invoke-static {}, Lh1/J;->m()Z

    move-result p1

    invoke-virtual {p0}, Lh1/v;->getShowLayoutBounds()Z

    move-result v0

    if-eq v0, p1, :cond_0

    invoke-virtual {p0, p1}, Lh1/v;->setShowLayoutBounds(Z)V

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object p1

    invoke-static {p1}, Lh1/v;->l(Lg1/I;)V

    :cond_0
    return-void
.end method

.method public final p(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lh1/v;->a1:Landroid/view/MotionEvent;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    if-ne v2, v3, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    cmpg-float v2, v2, v3

    if-nez v2, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    cmpg-float p1, p1, v0

    if-nez p1, :cond_1

    const/4 v1, 0x0

    :cond_1
    return v1
.end method

.method public final q([F)V
    .locals 5

    invoke-virtual {p0}, Lh1/v;->A()V

    iget-object v0, p0, Lh1/v;->D0:[F

    invoke-static {p1, v0}, LO0/G;->e([F[F)V

    iget-wide v0, p0, Lh1/v;->H0:J

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    iget-wide v1, p0, Lh1/v;->H0:J

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    iget-object v2, p0, Lh1/v;->C0:[F

    invoke-static {v2}, LO0/G;->d([F)V

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, LO0/G;->f(FFF[F)V

    invoke-static {p1, v2}, Lh1/J;->r([F[F)V

    return-void
.end method

.method public final r(J)J
    .locals 7

    invoke-virtual {p0}, Lh1/v;->A()V

    iget-object v0, p0, Lh1/v;->D0:[F

    invoke-static {p1, p2, v0}, LO0/G;->b(J[F)J

    move-result-wide p1

    const/16 v0, 0x20

    shr-long v1, p1, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    iget-wide v2, p0, Lh1/v;->H0:J

    shr-long/2addr v2, v0

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    add-float/2addr v2, v1

    const-wide v3, 0xffffffffL

    and-long/2addr p1, v3

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    iget-wide v5, p0, Lh1/v;->H0:J

    and-long/2addr v5, v3

    long-to-int p2, v5

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    add-float/2addr p2, p1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v1, p1

    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long v0, v1, v0

    and-long/2addr p1, v3

    or-long/2addr p1, v0

    return-wide p1
.end method

.method public final requestFocus(ILandroid/graphics/Rect;)Z
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    iget-object v0, v0, LM0/m;->c:LM0/v;

    invoke-virtual {v0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_4

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    invoke-static {p1}, LM0/f;->E(I)LM0/d;

    move-result-object p1

    if-eqz p1, :cond_1

    iget p1, p1, LM0/d;->a:I

    goto :goto_0

    :cond_1
    const/4 p1, 0x7

    :goto_0
    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    if-eqz p2, :cond_2

    invoke-static {p2}, LO0/q;->L(Landroid/graphics/Rect;)LN0/c;

    move-result-object p2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    new-instance v1, LM0/l;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, LM0/l;-><init>(II)V

    check-cast v0, LM0/m;

    invoke-virtual {v0, p1, p2, v1}, LM0/m;->e(ILN0/c;LK4/c;)Ljava/lang/Boolean;

    move-result-object p1

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_3
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_4
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method public final s(Z)V
    .locals 2

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    iget-object v1, v0, Lg1/Y;->b:LB/d;

    invoke-virtual {v1}, LB/d;->v()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lg1/Y;->e:Lo0/p;

    iget-object v1, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    iget v1, v1, Lx0/b;->K:I

    if-eqz v1, :cond_4

    :cond_0
    const-string v1, "AndroidOwner:measureAndLayout"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    :try_start_0
    iget-object p1, p0, Lh1/v;->j1:Lh1/t;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lg1/Y;->j(Lh1/t;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_2
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lg1/Y;->a(Z)V

    iget-boolean v0, p0, Lh1/v;->l0:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->dispatchOnGlobalLayout()V

    iput-boolean p1, p0, Lh1/v;->l0:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    invoke-static {}, Landroid/os/Trace;->endSection()V

    :cond_4
    return-void

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1
.end method

.method public setAccessibilityEventBatchIntervalMillis(J)V
    .locals 1

    iget-object v0, p0, Lh1/v;->d0:Lh1/B;

    iput-wide p1, v0, Lh1/B;->h:J

    return-void
.end method

.method public final setConfigurationChangeObserver(LK4/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lh1/v;->o0:LK4/c;

    return-void
.end method

.method public final setContentCaptureManager$ui_release(LJ0/d;)V
    .locals 0

    iput-object p1, p0, Lh1/v;->e0:LJ0/d;

    return-void
.end method

.method public setCoroutineContext(LB4/i;)V
    .locals 10

    iput-object p1, p0, Lh1/v;->P:LB4/i;

    invoke-virtual {p0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object p1

    iget-object p1, p1, Lg1/I;->m0:Lg1/f0;

    iget-object p1, p1, Lg1/f0;->f:LH0/p;

    instance-of v0, p1, La1/H;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, La1/H;

    invoke-virtual {v0}, La1/H;->m1()V

    :cond_0
    iget-object v0, p1, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_1

    const-string v0, "visitSubtreeIf called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v2, v1, [LH0/p;

    invoke-direct {v0, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object p1, p1, LH0/p;->I:LH0/p;

    iget-object v2, p1, LH0/p;->N:LH0/p;

    if-nez v2, :cond_2

    invoke-static {v0, p1}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    :goto_0
    iget p1, v0, Lx0/b;->K:I

    if-eqz p1, :cond_c

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LH0/p;

    iget v2, p1, LH0/p;->L:I

    and-int/2addr v2, v1

    if-eqz v2, :cond_b

    move-object v2, p1

    :goto_1
    if-eqz v2, :cond_b

    iget v3, v2, LH0/p;->K:I

    and-int/2addr v3, v1

    if-eqz v3, :cond_a

    const/4 v3, 0x0

    move-object v4, v2

    move-object v5, v3

    :goto_2
    if-eqz v4, :cond_a

    instance-of v6, v4, Lg1/x0;

    if-eqz v6, :cond_3

    check-cast v4, Lg1/x0;

    instance-of v6, v4, La1/H;

    if-eqz v6, :cond_9

    check-cast v4, La1/H;

    invoke-virtual {v4}, La1/H;->m1()V

    goto :goto_5

    :cond_3
    iget v6, v4, LH0/p;->K:I

    and-int/2addr v6, v1

    if-eqz v6, :cond_9

    instance-of v6, v4, Lg1/n;

    if-eqz v6, :cond_9

    move-object v6, v4

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    const/4 v7, 0x0

    :goto_3
    const/4 v8, 0x1

    if-eqz v6, :cond_8

    iget v9, v6, LH0/p;->K:I

    and-int/2addr v9, v1

    if-eqz v9, :cond_7

    add-int/lit8 v7, v7, 0x1

    if-ne v7, v8, :cond_4

    move-object v4, v6

    goto :goto_4

    :cond_4
    if-nez v5, :cond_5

    new-instance v5, Lx0/b;

    new-array v8, v1, [LH0/p;

    invoke-direct {v5, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_5
    if-eqz v4, :cond_6

    invoke-virtual {v5, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v3

    :cond_6
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_7
    :goto_4
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_8
    if-ne v7, v8, :cond_9

    goto :goto_2

    :cond_9
    :goto_5
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_2

    :cond_a
    iget-object v2, v2, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_b
    invoke-static {v0, p1}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_c
    return-void
.end method

.method public final setLastMatrixRecalculationAnimationTime$ui_release(J)V
    .locals 0

    iput-wide p1, p0, Lh1/v;->F0:J

    return-void
.end method

.method public final setOnViewTreeOwnersAvailable(LK4/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/c;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0}, Lh1/v;->getViewTreeOwners()Lh1/m;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1

    iput-object p1, p0, Lh1/v;->K0:LK4/c;

    :cond_1
    return-void
.end method

.method public setShowLayoutBounds(Z)V
    .locals 0

    iput-boolean p1, p0, Lh1/v;->v0:Z

    return-void
.end method

.method public setUncaughtExceptionHandler(Lg1/y0;)V
    .locals 0

    iget-object p1, p0, Lh1/v;->z0:Lg1/Y;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final setUncaughtExceptionHandler$ui_release(Lg1/y0;)V
    .locals 0

    return-void
.end method

.method public final shouldDelayChildPressedState()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final t(Lg1/I;J)V
    .locals 2

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    const-string v1, "AndroidOwner:measureAndLayout"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0, p1, p2, p3}, Lg1/Y;->k(Lg1/I;J)V

    iget-object p1, v0, Lg1/Y;->b:LB/d;

    invoke-virtual {p1}, LB/d;->v()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lg1/Y;->a(Z)V

    iget-boolean p2, p0, Lh1/v;->l0:Z

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewTreeObserver;->dispatchOnGlobalLayout()V

    iput-boolean p1, p0, Lh1/v;->l0:Z

    :cond_0
    invoke-virtual {p0}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object p1

    invoke-virtual {p1}, Lp1/a;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_0
    move-exception p1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1
.end method

.method public final u(Lg1/r0;Z)V
    .locals 1

    iget-object v0, p0, Lh1/v;->i0:Ljava/util/ArrayList;

    if-nez p2, :cond_0

    iget-boolean p2, p0, Lh1/v;->k0:Z

    if-nez p2, :cond_3

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object p2, p0, Lh1/v;->j0:Ljava/util/ArrayList;

    if-eqz p2, :cond_3

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-boolean p2, p0, Lh1/v;->k0:Z

    if-nez p2, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lh1/v;->j0:Ljava/util/ArrayList;

    if-nez p2, :cond_2

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lh1/v;->j0:Ljava/util/ArrayList;

    :cond_2
    invoke-interface {p2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_0
    return-void
.end method

.method public final v()V
    .locals 9

    iget-boolean v0, p0, Lh1/v;->r0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v0

    iget-object v0, v0, Lg1/u0;->a:LF0/z;

    iget-object v2, v0, LF0/z;->g:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v0, v0, LF0/z;->f:Lx0/b;

    iget v3, v0, Lx0/b;->K:I

    move v4, v1

    move v5, v4

    :goto_0
    if-ge v4, v3, :cond_2

    iget-object v6, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v6, v6, v4

    check-cast v6, LF0/y;

    invoke-virtual {v6}, LF0/y;->e()V

    iget-object v6, v6, LF0/y;->f:LO/L;

    invoke-virtual {v6}, LO/L;->j()Z

    move-result v6

    if-nez v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    if-lez v5, :cond_1

    iget-object v6, v0, Lx0/b;->I:[Ljava/lang/Object;

    sub-int v7, v4, v5

    aget-object v8, v6, v4

    aput-object v8, v6, v7

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    iget-object v4, v0, Lx0/b;->I:[Ljava/lang/Object;

    sub-int v5, v3, v5

    invoke-static {v4, v5, v3}, Ly4/k;->l([Ljava/lang/Object;II)V

    iput v5, v0, Lx0/b;->K:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    iput-boolean v1, p0, Lh1/v;->r0:Z

    goto :goto_3

    :goto_2
    monitor-exit v2

    throw v0

    :cond_3
    :goto_3
    iget-object v0, p0, Lh1/v;->w0:Lh1/b0;

    if-eqz v0, :cond_4

    invoke-static {v0}, Lh1/v;->e(Landroid/view/ViewGroup;)V

    :cond_4
    iget-object v0, p0, Lh1/v;->q0:LI0/d;

    if-eqz v0, :cond_6

    iget-object v2, v0, LI0/d;->h:LO/z;

    iget v3, v2, LO/z;->d:I

    if-nez v3, :cond_5

    iget-boolean v3, v0, LI0/d;->i:Z

    if-eqz v3, :cond_5

    iget-object v3, v0, LI0/d;->a:Lh4/c;

    iget-object v3, v3, Lh4/c;->J:Ljava/lang/Object;

    check-cast v3, Landroid/view/autofill/AutofillManager;

    invoke-virtual {v3}, Landroid/view/autofill/AutofillManager;->commit()V

    iput-boolean v1, v0, LI0/d;->i:Z

    :cond_5
    iget v2, v2, LO/z;->d:I

    if-eqz v2, :cond_6

    const/4 v2, 0x1

    iput-boolean v2, v0, LI0/d;->i:Z

    :cond_6
    :goto_4
    iget-object v0, p0, Lh1/v;->d1:LO/H;

    invoke-virtual {v0}, LO/H;->h()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lh1/v;->d1:LO/H;

    invoke-virtual {v0, v1}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lh1/v;->d1:LO/H;

    iget v0, v0, LO/H;->b:I

    move v2, v1

    :goto_5
    if-ge v2, v0, :cond_9

    iget-object v3, p0, Lh1/v;->d1:LO/H;

    invoke-virtual {v3, v2}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LK4/a;

    iget-object v4, p0, Lh1/v;->d1:LO/H;

    const/4 v5, 0x0

    if-ltz v2, :cond_8

    iget v6, v4, LO/H;->b:I

    if-ge v2, v6, :cond_8

    iget-object v4, v4, LO/H;->a:[Ljava/lang/Object;

    aget-object v6, v4, v2

    aput-object v5, v4, v2

    if-eqz v3, :cond_7

    invoke-interface {v3}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    invoke-virtual {v4, v2}, LO/H;->m(I)V

    throw v5

    :cond_9
    iget-object v2, p0, Lh1/v;->d1:LO/H;

    invoke-virtual {v2, v1, v0}, LO/H;->k(II)V

    goto :goto_4

    :cond_a
    return-void
.end method

.method public final w(Lg1/I;)V
    .locals 3

    iget-object v0, p0, Lh1/v;->d0:Lh1/B;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lh1/B;->A:Z

    invoke-virtual {v0}, Lh1/B;->q()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lh1/B;->s(Lg1/I;)V

    :goto_0
    iget-object p1, p0, Lh1/v;->e0:LJ0/d;

    iput-boolean v1, p1, LJ0/d;->O:Z

    invoke-virtual {p1}, LJ0/d;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object p1, p1, LJ0/d;->P:LW4/c;

    invoke-interface {p1, v0}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public final x(Lg1/I;ZZZ)V
    .locals 4

    iget-object v0, p0, Lh1/v;->z0:Lg1/Y;

    if-eqz p2, :cond_b

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p1, Lg1/I;->O:Lg1/I;

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "Error: requestLookaheadRemeasure cannot be called on a node outside LookaheadScope"

    invoke-static {p2}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iget-object p2, p1, Lg1/I;->n0:Lg1/M;

    iget-object v1, p2, Lg1/M;->d:Lg1/E;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    if-eq v1, v2, :cond_c

    const/4 v3, 0x2

    if-eq v1, v3, :cond_a

    const/4 v3, 0x3

    if-eq v1, v3, :cond_a

    const/4 v3, 0x4

    if-ne v1, v3, :cond_9

    iget-boolean v1, p2, Lg1/M;->e:Z

    if-eqz v1, :cond_1

    if-nez p3, :cond_1

    goto/16 :goto_2

    :cond_1
    iput-boolean v2, p2, Lg1/M;->e:Z

    iget-object p2, p2, Lg1/M;->p:Lg1/a0;

    iput-boolean v2, p2, Lg1/a0;->d0:Z

    iget-boolean p2, p1, Lg1/I;->x0:Z

    if-eqz p2, :cond_2

    goto/16 :goto_2

    :cond_2
    invoke-virtual {p1}, Lg1/I;->J()Ljava/lang/Boolean;

    move-result-object p2

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p2, p3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    iget-object p3, v0, Lg1/Y;->b:LB/d;

    if-nez p2, :cond_3

    invoke-static {p1}, Lg1/Y;->h(Lg1/I;)Z

    move-result p2

    if-eqz p2, :cond_4

    :cond_3
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p2

    if-eqz p2, :cond_7

    iget-object p2, p2, Lg1/I;->n0:Lg1/M;

    iget-boolean p2, p2, Lg1/M;->e:Z

    if-ne p2, v2, :cond_7

    :cond_4
    invoke-virtual {p1}, Lg1/I;->I()Z

    move-result p2

    if-nez p2, :cond_5

    invoke-static {p1}, Lg1/Y;->i(Lg1/I;)Z

    move-result p2

    if-eqz p2, :cond_8

    :cond_5
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Lg1/I;->q()Z

    move-result p2

    if-ne p2, v2, :cond_6

    goto :goto_1

    :cond_6
    sget-object p2, Lg1/w;->K:Lg1/w;

    invoke-virtual {p3, p1, p2}, LB/d;->c(Lg1/I;Lg1/w;)V

    goto :goto_1

    :cond_7
    sget-object p2, Lg1/w;->I:Lg1/w;

    invoke-virtual {p3, p1, p2}, LB/d;->c(Lg1/I;Lg1/w;)V

    :cond_8
    :goto_1
    iget-boolean p2, v0, Lg1/Y;->d:Z

    if-nez p2, :cond_c

    if-eqz p4, :cond_c

    invoke-virtual {p0, p1}, Lh1/v;->D(Lg1/I;)V

    goto :goto_2

    :cond_9
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_a
    new-instance p2, Lg1/X;

    invoke-direct {p2, p1, v2, p3}, Lg1/X;-><init>(Lg1/I;ZZ)V

    iget-object p1, v0, Lg1/Y;->h:Lx0/b;

    invoke-virtual {p1, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_b
    invoke-virtual {v0, p1, p3}, Lg1/Y;->p(Lg1/I;Z)Z

    move-result p2

    if-eqz p2, :cond_c

    if-eqz p4, :cond_c

    invoke-virtual {p0, p1}, Lh1/v;->D(Lg1/I;)V

    :cond_c
    :goto_2
    return-void
.end method

.method public final y(Lg1/I;ZZ)V
    .locals 7

    const/4 v0, 0x0

    sget-object v1, Lg1/w;->L:Lg1/w;

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    iget-object v5, p0, Lh1/v;->z0:Lg1/Y;

    const/4 v6, 0x1

    if-eqz p2, :cond_b

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p1, Lg1/I;->n0:Lg1/M;

    iget-object p2, p2, Lg1/M;->d:Lg1/E;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    if-eqz p2, :cond_1

    if-eq p2, v6, :cond_13

    if-eq p2, v4, :cond_1

    if-eq p2, v3, :cond_13

    if-ne p2, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_1
    :goto_0
    iget-object p2, p1, Lg1/I;->n0:Lg1/M;

    iget-boolean v2, p2, Lg1/M;->e:Z

    if-nez v2, :cond_2

    iget-boolean v2, p2, Lg1/M;->f:Z

    if-eqz v2, :cond_3

    :cond_2
    if-nez p3, :cond_3

    goto/16 :goto_6

    :cond_3
    iput-boolean v6, p2, Lg1/M;->f:Z

    iput-boolean v6, p2, Lg1/M;->g:Z

    iget-object p2, p2, Lg1/M;->p:Lg1/a0;

    iput-boolean v6, p2, Lg1/a0;->e0:Z

    iput-boolean v6, p2, Lg1/a0;->f0:Z

    iget-boolean p2, p1, Lg1/I;->x0:Z

    if-eqz p2, :cond_4

    goto/16 :goto_6

    :cond_4
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p2

    invoke-virtual {p1}, Lg1/I;->J()Ljava/lang/Boolean;

    move-result-object p3

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p3, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    iget-object v2, v5, Lg1/Y;->b:LB/d;

    if-eqz p3, :cond_7

    if-eqz p2, :cond_5

    iget-object p3, p2, Lg1/I;->n0:Lg1/M;

    iget-boolean p3, p3, Lg1/M;->e:Z

    if-ne p3, v6, :cond_5

    goto :goto_1

    :cond_5
    if-eqz p2, :cond_6

    iget-object p3, p2, Lg1/I;->n0:Lg1/M;

    iget-boolean p3, p3, Lg1/M;->f:Z

    if-ne p3, v6, :cond_6

    goto :goto_1

    :cond_6
    sget-object p2, Lg1/w;->J:Lg1/w;

    invoke-virtual {v2, p1, p2}, LB/d;->c(Lg1/I;Lg1/w;)V

    goto :goto_2

    :cond_7
    :goto_1
    invoke-virtual {p1}, Lg1/I;->I()Z

    move-result p3

    if-eqz p3, :cond_a

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Lg1/I;->p()Z

    move-result p3

    if-ne p3, v6, :cond_8

    goto :goto_2

    :cond_8
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Lg1/I;->q()Z

    move-result p2

    if-ne p2, v6, :cond_9

    goto :goto_2

    :cond_9
    invoke-virtual {v2, p1, v1}, LB/d;->c(Lg1/I;Lg1/w;)V

    :cond_a
    :goto_2
    iget-boolean p1, v5, Lg1/Y;->d:Z

    if-nez p1, :cond_13

    invoke-virtual {p0, v0}, Lh1/v;->D(Lg1/I;)V

    goto/16 :goto_6

    :cond_b
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p1, Lg1/I;->n0:Lg1/M;

    iget-object p2, p2, Lg1/M;->d:Lg1/E;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    if-eqz p2, :cond_13

    if-eq p2, v6, :cond_13

    if-eq p2, v4, :cond_13

    if-eq p2, v3, :cond_13

    if-ne p2, v2, :cond_12

    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p2

    if-eqz p2, :cond_d

    invoke-virtual {p2}, Lg1/I;->I()Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_3

    :cond_c
    const/4 v2, 0x0

    goto :goto_4

    :cond_d
    :goto_3
    move v2, v6

    :goto_4
    iget-object v3, p1, Lg1/I;->n0:Lg1/M;

    if-nez p3, :cond_e

    invoke-virtual {p1}, Lg1/I;->q()Z

    move-result p3

    if-nez p3, :cond_13

    invoke-virtual {p1}, Lg1/I;->p()Z

    move-result p3

    if-eqz p3, :cond_e

    invoke-virtual {p1}, Lg1/I;->I()Z

    move-result p3

    if-ne p3, v2, :cond_e

    invoke-virtual {p1}, Lg1/I;->I()Z

    move-result p3

    iget-object v4, v3, Lg1/M;->p:Lg1/a0;

    iget-boolean v4, v4, Lg1/a0;->c0:Z

    if-ne p3, v4, :cond_e

    goto :goto_6

    :cond_e
    iget-object p3, v3, Lg1/M;->p:Lg1/a0;

    iput-boolean v6, p3, Lg1/a0;->e0:Z

    iput-boolean v6, p3, Lg1/a0;->f0:Z

    iget-boolean v3, p1, Lg1/I;->x0:Z

    if-eqz v3, :cond_f

    goto :goto_6

    :cond_f
    iget-boolean p3, p3, Lg1/a0;->c0:Z

    if-eqz p3, :cond_13

    if-eqz v2, :cond_13

    if-eqz p2, :cond_10

    invoke-virtual {p2}, Lg1/I;->p()Z

    move-result p3

    if-ne p3, v6, :cond_10

    goto :goto_5

    :cond_10
    if-eqz p2, :cond_11

    invoke-virtual {p2}, Lg1/I;->q()Z

    move-result p2

    if-ne p2, v6, :cond_11

    goto :goto_5

    :cond_11
    iget-object p2, v5, Lg1/Y;->b:LB/d;

    invoke-virtual {p2, p1, v1}, LB/d;->c(Lg1/I;Lg1/w;)V

    :goto_5
    iget-boolean p1, v5, Lg1/Y;->d:Z

    if-nez p1, :cond_13

    invoke-virtual {p0, v0}, Lh1/v;->D(Lg1/I;)V

    goto :goto_6

    :cond_12
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_13
    :goto_6
    return-void
.end method

.method public final z()V
    .locals 3

    iget-object v0, p0, Lh1/v;->d0:Lh1/B;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lh1/B;->A:Z

    invoke-virtual {v0}, Lh1/B;->q()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-boolean v2, v0, Lh1/B;->L:Z

    if-nez v2, :cond_0

    iput-boolean v1, v0, Lh1/B;->L:Z

    iget-object v2, v0, Lh1/B;->l:Landroid/os/Handler;

    iget-object v0, v0, Lh1/B;->N:LG1/a;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    iget-object v0, p0, Lh1/v;->e0:LJ0/d;

    iput-boolean v1, v0, LJ0/d;->O:Z

    invoke-virtual {v0}, LJ0/d;->e()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-boolean v2, v0, LJ0/d;->V:Z

    if-nez v2, :cond_1

    iput-boolean v1, v0, LJ0/d;->V:Z

    iget-object v1, v0, LJ0/d;->Q:Landroid/os/Handler;

    iget-object v0, v0, LJ0/d;->W:LG1/a;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
