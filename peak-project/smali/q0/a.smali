.class public final synthetic Lq0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Lq0/j;

.field public final synthetic J:Z

.field public final synthetic K:Z


# direct methods
.method public synthetic constructor <init>(Lq0/j;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/a;->I:Lq0/j;

    iput-boolean p2, p0, Lq0/a;->J:Z

    iput-boolean p3, p0, Lq0/a;->K:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    check-cast p1, Lo1/j;

    iget-object v0, p0, Lq0/a;->I:Lq0/j;

    invoke-interface {v0}, Lq0/j;->a()J

    move-result-wide v3

    sget-object v0, Lq0/G;->c:Lo1/w;

    new-instance v7, Lq0/F;

    iget-boolean v1, p0, Lq0/a;->J:Z

    if-eqz v1, :cond_0

    sget-object v1, Lf0/F;->J:Lf0/F;

    :goto_0
    move-object v2, v1

    goto :goto_1

    :cond_0
    sget-object v1, Lf0/F;->K:Lf0/F;

    goto :goto_0

    :goto_1
    iget-boolean v1, p0, Lq0/a;->K:Z

    if-eqz v1, :cond_1

    sget-object v1, Lq0/E;->I:Lq0/E;

    :goto_2
    move-object v5, v1

    goto :goto_3

    :cond_1
    sget-object v1, Lq0/E;->K:Lq0/E;

    goto :goto_2

    :goto_3
    const-wide v8, 0x7fffffff7fffffffL

    and-long/2addr v8, v3

    const-wide v10, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v1, v8, v10

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    :goto_4
    move v6, v1

    goto :goto_5

    :cond_2
    const/4 v1, 0x0

    goto :goto_4

    :goto_5
    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lq0/F;-><init>(Lf0/F;JLq0/E;Z)V

    invoke-virtual {p1, v0, v7}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
