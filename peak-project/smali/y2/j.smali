.class public final Ly2/j;
.super Lx2/x;
.source "SourceFile"


# instance fields
.field public final f:Ly2/i;

.field public final g:LD0/g;

.field public h:LK4/c;

.field public i:LK4/c;

.field public j:LK4/c;

.field public k:LK4/c;

.field public l:LK4/c;


# direct methods
.method public constructor <init>(Ly2/i;Ljava/lang/String;LD0/g;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lx2/x;-><init>(Lx2/M;Ljava/lang/String;)V

    iput-object p1, p0, Ly2/j;->f:Ly2/i;

    iput-object p3, p0, Ly2/j;->g:LD0/g;

    return-void
.end method


# virtual methods
.method public final a()Lx2/w;
    .locals 2

    invoke-super {p0}, Lx2/x;->a()Lx2/w;

    move-result-object v0

    check-cast v0, Ly2/h;

    iget-object v1, p0, Ly2/j;->h:LK4/c;

    iput-object v1, v0, Ly2/h;->S:LK4/c;

    iget-object v1, p0, Ly2/j;->i:LK4/c;

    iput-object v1, v0, Ly2/h;->T:LK4/c;

    iget-object v1, p0, Ly2/j;->j:LK4/c;

    iput-object v1, v0, Ly2/h;->U:LK4/c;

    iget-object v1, p0, Ly2/j;->k:LK4/c;

    iput-object v1, v0, Ly2/h;->V:LK4/c;

    iget-object v1, p0, Ly2/j;->l:LK4/c;

    iput-object v1, v0, Ly2/h;->W:LK4/c;

    return-object v0
.end method

.method public final b()Lx2/w;
    .locals 3

    new-instance v0, Ly2/h;

    iget-object v1, p0, Ly2/j;->f:Ly2/i;

    iget-object v2, p0, Ly2/j;->g:LD0/g;

    invoke-direct {v0, v1, v2}, Ly2/h;-><init>(Ly2/i;LD0/g;)V

    return-object v0
.end method
