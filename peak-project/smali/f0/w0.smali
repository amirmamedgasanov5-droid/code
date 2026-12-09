.class public final Lf0/w0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public b:Lo0/p;

.field public c:Lo0/p;

.field public d:I

.field public e:Ljava/lang/Long;

.field public f:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x186a0

    iput v0, p0, Lf0/w0;->a:I

    return-void
.end method


# virtual methods
.method public final a(Lw1/u;)V
    .locals 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lf0/w0;->f:Z

    iget-object v0, p0, Lf0/w0;->b:Lo0/p;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, Lw1/u;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {p1, v0}, Lw1/u;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p1, Lw1/u;->a:Lr1/g;

    iget-object v2, v0, Lr1/g;->J:Ljava/lang/String;

    iget-object v3, p0, Lf0/w0;->b:Lo0/p;

    if-eqz v3, :cond_2

    iget-object v3, v3, Lo0/p;->K:Ljava/lang/Object;

    check-cast v3, Lw1/u;

    iget-object v3, v3, Lw1/u;->a:Lr1/g;

    iget-object v3, v3, Lr1/g;->J:Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v3, v1

    :goto_1
    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v0, p0, Lf0/w0;->b:Lo0/p;

    if-eqz v0, :cond_3

    iput-object p1, v0, Lo0/p;->K:Ljava/lang/Object;

    :cond_3
    return-void

    :cond_4
    iget-object v2, p0, Lf0/w0;->b:Lo0/p;

    new-instance v3, Lo0/p;

    const/16 v4, 0x16

    invoke-direct {v3, v2, v4, p1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v3, p0, Lf0/w0;->b:Lo0/p;

    iput-object v1, p0, Lf0/w0;->c:Lo0/p;

    iget p1, p0, Lf0/w0;->d:I

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p1

    iput v0, p0, Lf0/w0;->d:I

    iget p1, p0, Lf0/w0;->a:I

    if-le v0, p1, :cond_9

    iget-object p1, p0, Lf0/w0;->b:Lo0/p;

    if-eqz p1, :cond_5

    iget-object v0, p1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lo0/p;

    goto :goto_2

    :cond_5
    move-object v0, v1

    :goto_2
    if-nez v0, :cond_6

    goto :goto_5

    :cond_6
    :goto_3
    if-eqz p1, :cond_7

    iget-object v0, p1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lo0/p;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lo0/p;

    goto :goto_4

    :cond_7
    move-object v0, v1

    :goto_4
    if-eqz v0, :cond_8

    iget-object p1, p1, Lo0/p;->J:Ljava/lang/Object;

    check-cast p1, Lo0/p;

    goto :goto_3

    :cond_8
    if-eqz p1, :cond_9

    iput-object v1, p1, Lo0/p;->J:Ljava/lang/Object;

    :cond_9
    :goto_5
    return-void
.end method
