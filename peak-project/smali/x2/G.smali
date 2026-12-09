.class public final Lx2/G;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lx2/E;

.field public b:Z

.field public c:Z

.field public d:I

.field public e:Ljava/lang/String;

.field public f:Z

.field public g:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lx2/E;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, -0x1

    iput v1, v0, Lx2/E;->c:I

    iput v1, v0, Lx2/E;->g:I

    iput v1, v0, Lx2/E;->h:I

    iput-object v0, p0, Lx2/G;->a:Lx2/E;

    const/4 v0, -0x1

    iput v0, p0, Lx2/G;->d:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;LK4/c;)V
    .locals 1

    invoke-static {p1}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lx2/G;->e:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lx2/G;->d:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lx2/G;->f:Z

    new-instance p1, Lx2/O;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-interface {p2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean p1, p1, Lx2/O;->a:Z

    iput-boolean p1, p0, Lx2/G;->f:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lx2/G;->g:Z

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Cannot pop up to an empty route"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
