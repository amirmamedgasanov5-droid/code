.class public final Lx2/n;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Lkotlin/jvm/internal/q;

.field public final synthetic J:Lkotlin/jvm/internal/q;

.field public final synthetic K:Lx2/C;

.field public final synthetic L:Z

.field public final synthetic M:Ly4/j;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/q;Lkotlin/jvm/internal/q;Lx2/C;ZLy4/j;)V
    .locals 0

    iput-object p1, p0, Lx2/n;->I:Lkotlin/jvm/internal/q;

    iput-object p2, p0, Lx2/n;->J:Lkotlin/jvm/internal/q;

    iput-object p3, p0, Lx2/n;->K:Lx2/C;

    iput-boolean p4, p0, Lx2/n;->L:Z

    iput-object p5, p0, Lx2/n;->M:Ly4/j;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lx2/k;

    const-string v0, "entry"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lx2/n;->I:Lkotlin/jvm/internal/q;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lkotlin/jvm/internal/q;->I:Z

    iget-object v0, p0, Lx2/n;->J:Lkotlin/jvm/internal/q;

    iput-boolean v1, v0, Lkotlin/jvm/internal/q;->I:Z

    iget-boolean v0, p0, Lx2/n;->L:Z

    iget-object v1, p0, Lx2/n;->M:Ly4/j;

    iget-object v2, p0, Lx2/n;->K:Lx2/C;

    invoke-virtual {v2, p1, v0, v1}, Lx2/C;->p(Lx2/k;ZLy4/j;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
