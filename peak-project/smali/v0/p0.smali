.class public final Lv0/p0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lv0/x;

.field public b:I

.field public c:Lv0/a;

.field public d:LK4/e;

.field public e:I

.field public f:LO/D;

.field public g:LO/L;


# direct methods
.method public constructor <init>(Lv0/x;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/p0;->a:Lv0/x;

    return-void
.end method

.method public static a(Lv0/E;LO/L;)Z
    .locals 2

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.DerivedState<kotlin.Any?>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lv0/E;->K:Lv0/U;

    if-nez v0, :cond_0

    sget-object v0, Lv0/U;->N:Lv0/U;

    :cond_0
    invoke-virtual {p0}, Lv0/E;->i()Lv0/D;

    move-result-object v1

    iget-object v1, v1, Lv0/D;->f:Ljava/lang/Object;

    invoke-virtual {p1, p0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lv0/K0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method


# virtual methods
.method public final b()Z
    .locals 2

    iget-object v0, p0, Lv0/p0;->a:Lv0/x;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lv0/p0;->c:Lv0/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lv0/a;->a()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public final c(Ljava/lang/Object;)Lv0/O;
    .locals 1

    iget-object v0, p0, Lv0/p0;->a:Lv0/x;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lv0/x;->s(Lv0/p0;Ljava/lang/Object;)Lv0/O;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    sget-object p1, Lv0/O;->I:Lv0/O;

    :cond_1
    return-object p1
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, Lv0/p0;->a:Lv0/x;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lv0/x;->W:Z

    iget-object v0, v0, Lv0/x;->b0:LV/H0;

    invoke-virtual {v0}, LV/H0;->b()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lv0/p0;->a:Lv0/x;

    iput-object v0, p0, Lv0/p0;->f:LO/D;

    iput-object v0, p0, Lv0/p0;->g:LO/L;

    iput-object v0, p0, Lv0/p0;->d:LK4/e;

    return-void
.end method

.method public final e(Z)V
    .locals 1

    iget v0, p0, Lv0/p0;->b:I

    if-eqz p1, :cond_0

    or-int/lit8 p1, v0, 0x20

    goto :goto_0

    :cond_0
    and-int/lit8 p1, v0, -0x21

    :goto_0
    iput p1, p0, Lv0/p0;->b:I

    return-void
.end method

.method public final f(LK4/e;)V
    .locals 0

    iput-object p1, p0, Lv0/p0;->d:LK4/e;

    return-void
.end method
