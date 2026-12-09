.class public final LH1/q;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LH1/M;

.field public final synthetic J:LK4/a;

.field public final synthetic K:LH1/N;

.field public final synthetic L:LD0/g;

.field public final synthetic M:I

.field public final synthetic N:I


# direct methods
.method public constructor <init>(LH1/M;LK4/a;LH1/N;LD0/g;II)V
    .locals 0

    iput-object p1, p0, LH1/q;->I:LH1/M;

    iput-object p2, p0, LH1/q;->J:LK4/a;

    iput-object p3, p0, LH1/q;->K:LH1/N;

    iput-object p4, p0, LH1/q;->L:LD0/g;

    iput p5, p0, LH1/q;->M:I

    iput p6, p0, LH1/q;->N:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LH1/q;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object v3, p0, LH1/q;->L:LD0/g;

    iget-object v1, p0, LH1/q;->J:LK4/a;

    iget v6, p0, LH1/q;->N:I

    iget-object v0, p0, LH1/q;->I:LH1/M;

    iget-object v2, p0, LH1/q;->K:LH1/N;

    invoke-static/range {v0 .. v6}, LH1/t;->a(LH1/M;LK4/a;LH1/N;LD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
