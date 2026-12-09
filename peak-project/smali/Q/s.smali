.class public final LQ/s;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LR/x0;

.field public final synthetic J:LK4/c;

.field public final synthetic K:LH0/q;

.field public final synthetic L:LQ/P;

.field public final synthetic M:LQ/Q;

.field public final synthetic N:LK4/e;

.field public final synthetic O:LD0/g;

.field public final synthetic P:I


# direct methods
.method public constructor <init>(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LK4/e;LD0/g;I)V
    .locals 0

    iput-object p1, p0, LQ/s;->I:LR/x0;

    iput-object p2, p0, LQ/s;->J:LK4/c;

    iput-object p3, p0, LQ/s;->K:LH0/q;

    iput-object p4, p0, LQ/s;->L:LQ/P;

    iput-object p5, p0, LQ/s;->M:LQ/Q;

    iput-object p6, p0, LQ/s;->N:LK4/e;

    iput-object p7, p0, LQ/s;->O:LD0/g;

    iput p8, p0, LQ/s;->P:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LQ/s;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v6, p0, LQ/s;->O:LD0/g;

    iget-object v4, p0, LQ/s;->M:LQ/Q;

    iget-object v5, p0, LQ/s;->N:LK4/e;

    iget-object v0, p0, LQ/s;->I:LR/x0;

    iget-object v1, p0, LQ/s;->J:LK4/c;

    iget-object v2, p0, LQ/s;->K:LH0/q;

    iget-object v3, p0, LQ/s;->L:LQ/P;

    invoke-static/range {v0 .. v8}, Landroidx/compose/animation/b;->a(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LK4/e;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
