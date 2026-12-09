.class public final LH1/e;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LK4/a;

.field public final synthetic J:LH1/D;

.field public final synthetic K:LD0/g;

.field public final synthetic L:I

.field public final synthetic M:I


# direct methods
.method public constructor <init>(LK4/a;LH1/D;LD0/g;II)V
    .locals 0

    iput-object p1, p0, LH1/e;->I:LK4/a;

    iput-object p2, p0, LH1/e;->J:LH1/D;

    iput-object p3, p0, LH1/e;->K:LD0/g;

    iput p4, p0, LH1/e;->L:I

    iput p5, p0, LH1/e;->M:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    move-object v3, p1

    check-cast v3, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LH1/e;->L:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v4

    iget-object v2, p0, LH1/e;->K:LD0/g;

    iget-object v0, p0, LH1/e;->I:LK4/a;

    iget v5, p0, LH1/e;->M:I

    iget-object v1, p0, LH1/e;->J:LH1/D;

    invoke-static/range {v0 .. v5}, LO3/M;->a(LK4/a;LH1/D;LD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
