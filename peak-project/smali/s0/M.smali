.class public final Ls0/M;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LW/i;

.field public final synthetic J:Ls0/C;

.field public final synthetic K:Z


# direct methods
.method public constructor <init>(LW/i;Ls0/C;Z)V
    .locals 0

    iput-object p1, p0, Ls0/M;->I:LW/i;

    iput-object p2, p0, Ls0/M;->J:Ls0/C;

    iput-boolean p3, p0, Ls0/M;->K:Z

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    check-cast p1, Ls0/Y;

    move-object v7, p2

    check-cast v7, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    sget-object v0, Ls0/K;->a:Ls0/K;

    iget-object v3, p0, Ls0/M;->J:Ls0/C;

    const/high16 v8, 0x30000

    iget-object v1, p0, Ls0/M;->I:LW/i;

    const/4 v2, 0x0

    iget-boolean v4, p0, Ls0/M;->K:Z

    const-wide/16 v5, 0x0

    invoke-virtual/range {v0 .. v8}, Ls0/K;->a(LW/i;LH0/q;Ls0/C;ZJLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
