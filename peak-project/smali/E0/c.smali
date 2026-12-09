.class public final LE0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/x0;


# instance fields
.field public I:LE0/o;

.field public J:LE0/k;

.field public K:Ljava/lang/String;

.field public L:Ljava/lang/Object;

.field public M:[Ljava/lang/Object;

.field public N:LE0/j;

.field public final O:LA2/e;


# direct methods
.method public constructor <init>(LE0/o;LE0/k;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE0/c;->I:LE0/o;

    iput-object p2, p0, LE0/c;->J:LE0/k;

    iput-object p3, p0, LE0/c;->K:Ljava/lang/String;

    iput-object p4, p0, LE0/c;->L:Ljava/lang/Object;

    iput-object p5, p0, LE0/c;->M:[Ljava/lang/Object;

    new-instance p1, LA2/e;

    const/4 p2, 0x2

    invoke-direct {p1, p2, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, LE0/c;->O:LA2/e;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, LE0/c;->N:LE0/j;

    if-eqz v0, :cond_0

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->H()V

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 0

    invoke-virtual {p0}, LE0/c;->c()V

    return-void
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, LE0/c;->J:LE0/k;

    iget-object v1, p0, LE0/c;->N:LE0/j;

    if-nez v1, :cond_4

    if-eqz v0, :cond_3

    iget-object v1, p0, LE0/c;->O:LA2/e;

    invoke-virtual {v1}, LA2/e;->invoke()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-interface {v0, v2}, LE0/k;->e(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v0, Ljava/lang/IllegalArgumentException;

    instance-of v1, v2, LF0/r;

    if-eqz v1, :cond_1

    check-cast v2, LF0/r;

    invoke-interface {v2}, LF0/r;->d()Lv0/K0;

    move-result-object v1

    sget-object v3, Lv0/U;->K:Lv0/U;

    if-eq v1, v3, :cond_0

    invoke-interface {v2}, LF0/r;->d()Lv0/K0;

    move-result-object v1

    sget-object v3, Lv0/U;->N:Lv0/U;

    if-eq v1, v3, :cond_0

    invoke-interface {v2}, LF0/r;->d()Lv0/K0;

    move-result-object v1

    sget-object v3, Lv0/U;->L:Lv0/U;

    if-eq v1, v3, :cond_0

    const-string v1, "If you use a custom SnapshotMutationPolicy for your MutableState you have to write a custom Saver"

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "MutableState containing "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " cannot be saved using the current SaveableStateRegistry. The default implementation only supports types which can be stored inside the Bundle. Please consider implementing a custom Saver for this class and pass it as a stateSaver parameter to rememberSaveable()."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    invoke-static {v2}, LE0/p;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v2, p0, LE0/c;->K:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, LE0/k;->f(Ljava/lang/String;LK4/a;)LE0/j;

    move-result-object v0

    iput-object v0, p0, LE0/c;->N:LE0/j;

    :cond_3
    return-void

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "entry("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LE0/c;->N:LE0/j;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ") is not null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final e()V
    .locals 1

    iget-object v0, p0, LE0/c;->N:LE0/j;

    if-eqz v0, :cond_0

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->H()V

    :cond_0
    return-void
.end method
