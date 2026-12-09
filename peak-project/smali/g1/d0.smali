.class public final Lg1/d0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:LH0/p;

.field public b:I

.field public c:Lx0/b;

.field public d:Lx0/b;

.field public e:Z

.field public final synthetic f:Lg1/f0;


# direct methods
.method public constructor <init>(Lg1/f0;LH0/p;ILx0/b;Lx0/b;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/d0;->f:Lg1/f0;

    iput-object p2, p0, Lg1/d0;->a:LH0/p;

    iput p3, p0, Lg1/d0;->b:I

    iput-object p4, p0, Lg1/d0;->c:Lx0/b;

    iput-object p5, p0, Lg1/d0;->d:Lx0/b;

    iput-boolean p6, p0, Lg1/d0;->e:Z

    return-void
.end method


# virtual methods
.method public final a(II)Z
    .locals 2

    iget-object v0, p0, Lg1/d0;->c:Lx0/b;

    iget v1, p0, Lg1/d0;->b:I

    add-int/2addr p1, v1

    iget-object v0, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object p1, v0, p1

    check-cast p1, LH0/o;

    iget-object v0, p0, Lg1/d0;->d:Lx0/b;

    add-int/2addr v1, p2

    iget-object p2, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object p2, p2, v1

    check-cast p2, LH0/o;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, LH0/a;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method
