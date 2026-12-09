.class public final Ly2/n;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Lx2/k;

.field public final synthetic J:Z

.field public final synthetic K:LF0/v;


# direct methods
.method public constructor <init>(LF0/v;Lx2/k;Z)V
    .locals 0

    iput-object p2, p0, Ly2/n;->I:Lx2/k;

    iput-boolean p3, p0, Ly2/n;->J:Z

    iput-object p1, p0, Ly2/n;->K:LF0/v;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lv0/H;

    new-instance p1, Ly2/m;

    iget-object v0, p0, Ly2/n;->I:Lx2/k;

    iget-boolean v1, p0, Ly2/n;->J:Z

    iget-object v2, p0, Ly2/n;->K:LF0/v;

    invoke-direct {p1, v2, v0, v1}, Ly2/m;-><init>(LF0/v;Lx2/k;Z)V

    iget-object v1, v0, Lx2/k;->P:Landroidx/lifecycle/w;

    invoke-virtual {v1, p1}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    new-instance v1, LR/K;

    const/16 v2, 0xb

    invoke-direct {v1, v0, v2, p1}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v1
.end method
