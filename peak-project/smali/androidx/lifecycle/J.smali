.class public final Landroidx/lifecycle/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/u;


# static fields
.field public static final Q:Landroidx/lifecycle/J;


# instance fields
.field public I:I

.field public J:I

.field public K:Z

.field public L:Z

.field public M:Landroid/os/Handler;

.field public final N:Landroidx/lifecycle/w;

.field public final O:LG1/a;

.field public final P:Landroidx/lifecycle/b0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/lifecycle/J;

    invoke-direct {v0}, Landroidx/lifecycle/J;-><init>()V

    sput-object v0, Landroidx/lifecycle/J;->Q:Landroidx/lifecycle/J;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/lifecycle/J;->K:Z

    iput-boolean v0, p0, Landroidx/lifecycle/J;->L:Z

    new-instance v1, Landroidx/lifecycle/w;

    invoke-direct {v1, p0, v0}, Landroidx/lifecycle/w;-><init>(Landroidx/lifecycle/u;Z)V

    iput-object v1, p0, Landroidx/lifecycle/J;->N:Landroidx/lifecycle/w;

    new-instance v0, LG1/a;

    const/16 v1, 0xd

    invoke-direct {v0, v1, p0}, LG1/a;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Landroidx/lifecycle/J;->O:LG1/a;

    new-instance v0, Landroidx/lifecycle/b0;

    invoke-direct {v0, p0}, Landroidx/lifecycle/b0;-><init>(Landroidx/lifecycle/J;)V

    iput-object v0, p0, Landroidx/lifecycle/J;->P:Landroidx/lifecycle/b0;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget v0, p0, Landroidx/lifecycle/J;->J:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Landroidx/lifecycle/J;->J:I

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Landroidx/lifecycle/J;->K:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/lifecycle/J;->N:Landroidx/lifecycle/w;

    sget-object v1, Landroidx/lifecycle/o;->ON_RESUME:Landroidx/lifecycle/o;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/lifecycle/J;->K:Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Landroidx/lifecycle/J;->M:Landroid/os/Handler;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Landroidx/lifecycle/J;->O:LG1/a;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final i()Landroidx/lifecycle/w;
    .locals 1

    iget-object v0, p0, Landroidx/lifecycle/J;->N:Landroidx/lifecycle/w;

    return-object v0
.end method
