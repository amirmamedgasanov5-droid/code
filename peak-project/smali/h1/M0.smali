.class public final Lh1/M0;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Lh1/a;

.field public final synthetic J:LO0/e;

.field public final synthetic K:LD/c;


# direct methods
.method public constructor <init>(Lh1/a;LO0/e;LD/c;)V
    .locals 0

    iput-object p1, p0, Lh1/M0;->I:Lh1/a;

    iput-object p2, p0, Lh1/M0;->J:LO0/e;

    iput-object p3, p0, Lh1/M0;->K:LD/c;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lh1/M0;->I:Lh1/a;

    iget-object v1, p0, Lh1/M0;->J:LO0/e;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object v1, p0, Lh1/M0;->K:LD/c;

    const-string v2, "listener"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, LO3/C4;->a(Landroid/view/View;)Lg2/a;

    move-result-object v0

    iget-object v0, v0, Lg2/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
