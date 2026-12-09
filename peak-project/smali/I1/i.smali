.class public final LI1/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Object;

.field public b:LI1/l;

.field public c:LI1/m;

.field public d:Z


# virtual methods
.method public final a(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, LI1/i;->d:Z

    iget-object v1, p0, LI1/i;->b:LI1/l;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v1, LI1/l;->J:LI1/k;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez p1, :cond_0

    sget-object p1, LI1/h;->O:Ljava/lang/Object;

    :cond_0
    sget-object v3, LI1/h;->N:LO3/C2;

    invoke-virtual {v3, v1, v2, p1}, LO3/C2;->b(LI1/h;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v1}, LI1/h;->c(LI1/h;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    iput-object v2, p0, LI1/i;->a:Ljava/lang/Object;

    iput-object v2, p0, LI1/i;->b:LI1/l;

    iput-object v2, p0, LI1/i;->c:LI1/m;

    :cond_2
    return v0
.end method

.method public final b(Ljava/lang/Throwable;)Z
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, LI1/i;->d:Z

    iget-object v1, p0, LI1/i;->b:LI1/l;

    if-eqz v1, :cond_0

    iget-object v1, v1, LI1/l;->J:LI1/k;

    invoke-virtual {v1, p1}, LI1/h;->i(Ljava/lang/Throwable;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, LI1/i;->a:Ljava/lang/Object;

    iput-object p1, p0, LI1/i;->b:LI1/l;

    iput-object p1, p0, LI1/i;->c:LI1/m;

    :cond_1
    return v0
.end method

.method public final finalize()V
    .locals 4

    iget-object v0, p0, LI1/i;->b:LI1/l;

    if-eqz v0, :cond_0

    iget-object v0, v0, LI1/l;->J:LI1/k;

    invoke-virtual {v0}, LI1/h;->isDone()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, LI1/b;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The completer object was garbage collected - this future would otherwise never complete. The tag was: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, LI1/i;->a:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2}, LI1/b;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, LI1/h;->i(Ljava/lang/Throwable;)Z

    :cond_0
    iget-boolean v0, p0, LI1/i;->d:Z

    if-nez v0, :cond_1

    iget-object v0, p0, LI1/i;->c:LI1/m;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LI1/m;->j(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method
