.class public final Lc/c;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Lc/e;

.field public final synthetic J:Z


# direct methods
.method public constructor <init>(Lc/e;Z)V
    .locals 0

    iput-object p1, p0, Lc/c;->I:Lc/e;

    iput-boolean p2, p0, Lc/c;->J:Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lc/c;->I:Lc/e;

    iget-boolean v1, p0, Lc/c;->J:Z

    iput-boolean v1, v0, Lb/v;->a:Z

    iget-object v0, v0, Lb/v;->c:Lkotlin/jvm/internal/i;

    if-eqz v0, :cond_0

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
