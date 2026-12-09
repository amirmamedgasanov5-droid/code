.class public final Ls0/N;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:Ls0/C;


# direct methods
.method public constructor <init>(Ls0/C;Z)V
    .locals 0

    iput-boolean p2, p0, Ls0/N;->I:Z

    iput-object p1, p0, Ls0/N;->J:Ls0/C;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    move-object v1, p1

    check-cast v1, Ls0/Y;

    move-object v9, p2

    check-cast v9, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p1

    sget-object v0, Ls0/K;->a:Ls0/K;

    and-int/lit8 p1, p1, 0xe

    const/high16 p2, 0x6000000

    or-int v10, p1, p2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    iget-boolean v3, p0, Ls0/N;->I:Z

    iget-object v4, p0, Ls0/N;->J:Ls0/C;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v0 .. v10}, Ls0/K;->b(Ls0/Y;LH0/q;ZLs0/C;LK4/e;LK4/f;FFLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
