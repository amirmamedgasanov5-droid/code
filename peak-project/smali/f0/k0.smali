.class public final Lf0/k0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lf0/T;

.field public final b:Lq0/Z;

.field public final c:Lw1/u;

.field public final d:Z

.field public final e:Z

.field public final f:Lq0/f0;

.field public final g:LV1/g;

.field public final h:Lf0/w0;

.field public final i:Lf0/D;

.field public final j:Lf0/K;

.field public final k:LK4/c;

.field public final l:I


# direct methods
.method public constructor <init>(Lf0/T;Lq0/Z;Lw1/u;ZZLq0/f0;LV1/g;Lf0/w0;Lf0/D;Lf0/q;I)V
    .locals 1

    sget-object v0, Lf0/O;->a:Lf0/L;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/k0;->a:Lf0/T;

    iput-object p2, p0, Lf0/k0;->b:Lq0/Z;

    iput-object p3, p0, Lf0/k0;->c:Lw1/u;

    iput-boolean p4, p0, Lf0/k0;->d:Z

    iput-boolean p5, p0, Lf0/k0;->e:Z

    iput-object p6, p0, Lf0/k0;->f:Lq0/f0;

    iput-object p7, p0, Lf0/k0;->g:LV1/g;

    iput-object p8, p0, Lf0/k0;->h:Lf0/w0;

    iput-object p9, p0, Lf0/k0;->i:Lf0/D;

    iput-object v0, p0, Lf0/k0;->j:Lf0/K;

    iput-object p10, p0, Lf0/k0;->k:LK4/c;

    iput p11, p0, Lf0/k0;->l:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)V
    .locals 3

    iget-object v0, p0, Lf0/k0;->a:Lf0/T;

    iget-object v0, v0, Lf0/T;->d:Lk/t;

    invoke-static {p1}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    new-instance v1, Lw1/i;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v0, p1}, Lk/t;->t(Ljava/util/List;)Lw1/u;

    move-result-object p1

    iget-object v0, p0, Lf0/k0;->k:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
