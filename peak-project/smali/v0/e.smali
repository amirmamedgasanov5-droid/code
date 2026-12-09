.class public final Lv0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Lv0/d;

.field public final synthetic J:Lv0/f;

.field public final synthetic K:Lkotlin/jvm/internal/s;


# direct methods
.method public constructor <init>(Lv0/d;Lv0/f;Lkotlin/jvm/internal/s;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/e;->I:Lv0/d;

    iput-object p2, p0, Lv0/e;->J:Lv0/f;

    iput-object p3, p0, Lv0/e;->K:Lkotlin/jvm/internal/s;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Ljava/lang/Throwable;

    iget-object p1, p0, Lv0/e;->I:Lv0/d;

    const/4 v0, 0x0

    iput-object v0, p1, Lv0/d;->a:LK4/c;

    iput-object v0, p1, Lv0/d;->b:LU4/g;

    iget-object p1, p0, Lv0/e;->J:Lv0/f;

    iget-object p1, p1, Lv0/f;->L:LD0/a;

    iget-object v0, p0, Lv0/e;->K:Lkotlin/jvm/internal/s;

    iget v0, v0, Lkotlin/jvm/internal/s;->I:I

    :cond_0
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    ushr-int/lit8 v2, v1, 0x1b

    and-int/lit8 v2, v2, 0xf

    if-ne v2, v0, :cond_1

    add-int/lit8 v2, v1, -0x1

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    invoke-virtual {p1, v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
