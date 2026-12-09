.class public final Lk2/g;
.super LP3/P;
.source "SourceFile"


# instance fields
.field public final a:Lk2/f;


# direct methods
.method public constructor <init>(Lk/D;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lk2/f;

    invoke-direct {v0, p1}, Lk2/f;-><init>(Lk/D;)V

    iput-object v0, p0, Lk2/g;->a:Lk2/f;

    return-void
.end method


# virtual methods
.method public final a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;
    .locals 1

    invoke-static {}, Li2/i;->d()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    iget-object v0, p0, Lk2/g;->a:Lk2/f;

    invoke-virtual {v0, p1}, Lk2/f;->a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;

    move-result-object p1

    return-object p1
.end method

.method public final b(Z)V
    .locals 1

    invoke-static {}, Li2/i;->d()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lk2/g;->a:Lk2/f;

    invoke-virtual {v0, p1}, Lk2/f;->b(Z)V

    return-void
.end method

.method public final c(Z)V
    .locals 2

    invoke-static {}, Li2/i;->d()Z

    move-result v0

    iget-object v1, p0, Lk2/g;->a:Lk2/f;

    if-nez v0, :cond_0

    iput-boolean p1, v1, Lk2/f;->c:Z

    goto :goto_0

    :cond_0
    invoke-virtual {v1, p1}, Lk2/f;->c(Z)V

    :goto_0
    return-void
.end method
