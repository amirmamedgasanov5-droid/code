.class public final Ly/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ly/f;

.field public final b:Ly/o;

.field public final c:LI1/l;

.field public final d:LI1/l;

.field public e:LI1/i;

.field public f:LI1/i;

.field public g:Z

.field public h:LC/b;


# direct methods
.method public constructor <init>(Ly/f;Ly/o;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ly/l;->g:Z

    iput-object p1, p0, Ly/l;->a:Ly/f;

    iput-object p2, p0, Ly/l;->b:Ly/o;

    new-instance p1, Ly/k;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Ly/k;-><init>(Ly/l;I)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    iput-object p1, p0, Ly/l;->c:LI1/l;

    new-instance p1, Ly/k;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Ly/k;-><init>(Ly/l;I)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    iput-object p1, p0, Ly/l;->d:LI1/l;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Ly/l;->d:LI1/l;

    iget-object v0, v0, LI1/l;->J:LI1/k;

    invoke-virtual {v0}, LI1/h;->isDone()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "The callback can only complete once."

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v0, p0, Ly/l;->f:LI1/i;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LI1/i;->a(Ljava/lang/Object;)Z

    return-void
.end method
