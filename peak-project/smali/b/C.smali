.class public final Lb/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb/c;


# instance fields
.field public final I:Lb/v;

.field public final synthetic J:Lb/D;


# direct methods
.method public constructor <init>(Lb/D;Lb/v;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "onBackPressedCallback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lb/C;->J:Lb/D;

    iput-object p2, p0, Lb/C;->I:Lb/v;

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 4

    iget-object v0, p0, Lb/C;->J:Lb/D;

    iget-object v1, v0, Lb/D;->b:Ly4/j;

    iget-object v2, p0, Lb/C;->I:Lb/v;

    invoke-virtual {v1, v2}, Ly4/j;->remove(Ljava/lang/Object;)Z

    iget-object v1, v0, Lb/D;->c:Lb/v;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Lb/v;->a()V

    iput-object v3, v0, Lb/D;->c:Lb/v;

    :cond_0
    iget-object v0, v2, Lb/v;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, v2, Lb/v;->c:Lkotlin/jvm/internal/i;

    if-eqz v0, :cond_1

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_1
    iput-object v3, v2, Lb/v;->c:Lkotlin/jvm/internal/i;

    return-void
.end method
