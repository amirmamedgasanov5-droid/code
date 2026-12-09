.class public abstract LO0/N;
.super LO0/q;
.source "SourceFile"


# instance fields
.field public e:Lh4/c;

.field public f:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v0, p0, LO0/N;->f:J

    return-void
.end method


# virtual methods
.method public abstract R(J)Landroid/graphics/Shader;
.end method

.method public final j(FJLO0/h;)V
    .locals 4

    iget-object v0, p0, LO0/N;->e:Lh4/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-wide v2, p0, LO0/N;->f:J

    invoke-static {v2, v3, p2, p3}, LN0/e;->a(JJ)Z

    move-result v2

    if-nez v2, :cond_3

    :cond_0
    invoke-static {p2, p3}, LN0/e;->e(J)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object v1, p0, LO0/N;->e:Lh4/c;

    const-wide p2, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide p2, p0, LO0/N;->f:J

    move-object v0, v1

    goto :goto_0

    :cond_1
    iget-object v0, p0, LO0/N;->e:Lh4/c;

    if-nez v0, :cond_2

    new-instance v0, Lh4/c;

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3}, Lh4/c;-><init>(IZ)V

    iput-object v0, p0, LO0/N;->e:Lh4/c;

    :cond_2
    invoke-virtual {p0, p2, p3}, LO0/N;->R(J)Landroid/graphics/Shader;

    move-result-object v2

    iput-object v2, v0, Lh4/c;->J:Ljava/lang/Object;

    iput-object v0, p0, LO0/N;->e:Lh4/c;

    iput-wide p2, p0, LO0/N;->f:J

    :cond_3
    :goto_0
    iget-object p2, p4, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getColor()I

    move-result p2

    invoke-static {p2}, LO0/q;->c(I)J

    move-result-wide p2

    sget-wide v2, LO0/u;->b:J

    invoke-static {p2, p3, v2, v3}, LO0/u;->c(JJ)Z

    move-result p2

    if-nez p2, :cond_4

    invoke-virtual {p4, v2, v3}, LO0/h;->e(J)V

    :cond_4
    iget-object p2, p4, LO0/h;->c:Landroid/graphics/Shader;

    if-eqz v0, :cond_5

    iget-object p3, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast p3, Landroid/graphics/Shader;

    goto :goto_1

    :cond_5
    move-object p3, v1

    :goto_1
    invoke-static {p2, p3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    if-eqz v0, :cond_6

    iget-object p2, v0, Lh4/c;->J:Ljava/lang/Object;

    move-object v1, p2

    check-cast v1, Landroid/graphics/Shader;

    :cond_6
    invoke-virtual {p4, v1}, LO0/h;->h(Landroid/graphics/Shader;)V

    :cond_7
    iget-object p2, p4, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getAlpha()I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x437f0000    # 255.0f

    div-float/2addr p2, p3

    cmpg-float p2, p2, p1

    if-nez p2, :cond_8

    goto :goto_2

    :cond_8
    invoke-virtual {p4, p1}, LO0/h;->c(F)V

    :goto_2
    return-void
.end method
