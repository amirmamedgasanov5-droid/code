.class public final Ls0/p;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LT0/b;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:LH0/q;

.field public final synthetic L:J

.field public final synthetic M:I


# direct methods
.method public constructor <init>(LT0/b;Ljava/lang/String;LH0/q;JI)V
    .locals 0

    iput-object p1, p0, Ls0/p;->I:LT0/b;

    iput-object p2, p0, Ls0/p;->J:Ljava/lang/String;

    iput-object p3, p0, Ls0/p;->K:LH0/q;

    iput-wide p4, p0, Ls0/p;->L:J

    iput p6, p0, Ls0/p;->M:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, Ls0/p;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object v0, p0, Ls0/p;->I:LT0/b;

    iget-object v1, p0, Ls0/p;->J:Ljava/lang/String;

    iget-object v2, p0, Ls0/p;->K:LH0/q;

    iget-wide v3, p0, Ls0/p;->L:J

    invoke-static/range {v0 .. v6}, Ls0/q;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
