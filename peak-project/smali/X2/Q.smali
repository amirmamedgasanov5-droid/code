.class public final LX2/Q;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lv0/g0;

.field public final b:Lv0/g0;

.field public final c:Lv0/g0;

.field public d:Z

.field public e:LX2/e0;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LX2/Q;->a:Lv0/g0;

    const-string v0, ""

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LX2/Q;->b:Lv0/g0;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LX2/Q;->c:Lv0/g0;

    const/4 v0, 0x1

    iput-boolean v0, p0, LX2/Q;->d:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    iget-object v0, p0, LX2/Q;->e:LX2/e0;

    invoke-virtual {p0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    iput-object v2, p0, LX2/Q;->e:LX2/e0;

    iget-object v3, p0, LX2/Q;->a:Lv0/g0;

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const-string v2, ""

    invoke-virtual {p0, v2}, LX2/Q;->e(Ljava/lang/String;)V

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, LX2/e0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final b(C)V
    .locals 2

    iget-boolean v0, p0, LX2/Q;->d:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, LX2/Q;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, LX2/Q;->d:Z

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_2

    invoke-virtual {p0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, LX2/Q;->e(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, LX2/Q;->b:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final d()Z
    .locals 1

    iget-object v0, p0, LX2/Q;->a:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final e(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, LX2/Q;->b:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method
