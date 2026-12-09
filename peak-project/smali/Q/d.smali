.class public final LQ/d;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/Object;

.field public final synthetic J:LH0/q;

.field public final synthetic K:LK4/c;

.field public final synthetic L:LH0/d;

.field public final synthetic M:Ljava/lang/String;

.field public final synthetic N:LK4/c;

.field public final synthetic O:LD0/g;

.field public final synthetic P:I

.field public final synthetic Q:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;II)V
    .locals 0

    iput-object p1, p0, LQ/d;->I:Ljava/lang/Object;

    iput-object p2, p0, LQ/d;->J:LH0/q;

    iput-object p3, p0, LQ/d;->K:LK4/c;

    iput-object p4, p0, LQ/d;->L:LH0/d;

    iput-object p5, p0, LQ/d;->M:Ljava/lang/String;

    iput-object p6, p0, LQ/d;->N:LK4/c;

    iput-object p7, p0, LQ/d;->O:LD0/g;

    iput p8, p0, LQ/d;->P:I

    iput p9, p0, LQ/d;->Q:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LQ/d;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v6, p0, LQ/d;->O:LD0/g;

    iget-object v4, p0, LQ/d;->M:Ljava/lang/String;

    iget v9, p0, LQ/d;->Q:I

    iget-object v0, p0, LQ/d;->I:Ljava/lang/Object;

    iget-object v1, p0, LQ/d;->J:LH0/q;

    iget-object v2, p0, LQ/d;->K:LK4/c;

    iget-object v3, p0, LQ/d;->L:LH0/d;

    iget-object v5, p0, LQ/d;->N:LK4/c;

    invoke-static/range {v0 .. v9}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
