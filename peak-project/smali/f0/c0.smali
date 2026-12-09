.class public final Lf0/c0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lr1/g;

.field public final b:Lr1/N;

.field public final c:I

.field public final d:I

.field public final e:Z

.field public final f:I

.field public final g:LD1/c;

.field public final h:Lv1/m;

.field public final i:Ljava/util/List;

.field public j:LK/d;

.field public k:LD1/m;


# direct methods
.method public constructor <init>(Lr1/g;Lr1/N;IIZILD1/c;Lv1/m;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/c0;->a:Lr1/g;

    iput-object p2, p0, Lf0/c0;->b:Lr1/N;

    iput p3, p0, Lf0/c0;->c:I

    iput p4, p0, Lf0/c0;->d:I

    iput-boolean p5, p0, Lf0/c0;->e:Z

    iput p6, p0, Lf0/c0;->f:I

    iput-object p7, p0, Lf0/c0;->g:LD1/c;

    iput-object p8, p0, Lf0/c0;->h:Lv1/m;

    iput-object p9, p0, Lf0/c0;->i:Ljava/util/List;

    if-lez p3, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "no maxLines"

    invoke-static {p1}, LX/a;->a(Ljava/lang/String;)V

    :goto_0
    if-lez p4, :cond_1

    goto :goto_1

    :cond_1
    const-string p1, "no minLines"

    invoke-static {p1}, LX/a;->a(Ljava/lang/String;)V

    :goto_1
    if-gt p4, p3, :cond_2

    goto :goto_2

    :cond_2
    const-string p1, "minLines greater than maxLines"

    invoke-static {p1}, LX/a;->a(Ljava/lang/String;)V

    :goto_2
    return-void
.end method


# virtual methods
.method public final a(LD1/m;)V
    .locals 7

    iget-object v0, p0, Lf0/c0;->j:LK/d;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lf0/c0;->k:LD1/m;

    if-ne p1, v1, :cond_0

    invoke-virtual {v0}, LK/d;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    iput-object p1, p0, Lf0/c0;->k:LD1/m;

    iget-object v0, p0, Lf0/c0;->b:Lr1/N;

    invoke-static {v0, p1}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v3

    new-instance v0, LK/d;

    iget-object v2, p0, Lf0/c0;->a:Lr1/g;

    iget-object v4, p0, Lf0/c0;->i:Ljava/util/List;

    iget-object v5, p0, Lf0/c0;->g:LD1/c;

    iget-object v6, p0, Lf0/c0;->h:Lv1/m;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, LK/d;-><init>(Lr1/g;Lr1/N;Ljava/util/List;LD1/c;Lv1/m;)V

    :cond_1
    iput-object v0, p0, Lf0/c0;->j:LK/d;

    return-void
.end method
