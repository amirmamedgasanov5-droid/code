.class public Lv2/b;
.super Landroidx/lifecycle/W;
.source "SourceFile"


# static fields
.field public static final d:Ln2/B;


# instance fields
.field public final b:LO/W;

.field public c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ln2/B;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ln2/B;-><init>(I)V

    sput-object v0, Lv2/b;->d:Ln2/B;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroidx/lifecycle/W;-><init>()V

    new-instance v0, LO/W;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LO/W;-><init>(I)V

    iput-object v0, p0, Lv2/b;->b:LO/W;

    iput-boolean v1, p0, Lv2/b;->c:Z

    return-void
.end method


# virtual methods
.method public final c()V
    .locals 10

    iget-object v0, p0, Lv2/b;->b:LO/W;

    invoke-virtual {v0}, LO/W;->f()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x0

    if-ge v3, v1, :cond_4

    invoke-virtual {v0, v3}, LO/W;->g(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv2/a;

    iget-object v6, v5, Lv2/a;->l:Lq3/d;

    invoke-virtual {v6}, Lq3/d;->a()V

    const/4 v7, 0x1

    iput-boolean v7, v6, Lq3/d;->c:Z

    iget-object v8, v5, Lv2/a;->n:LV/H0;

    if-eqz v8, :cond_0

    invoke-virtual {v5, v8}, Lv2/a;->i(Landroidx/lifecycle/F;)V

    :cond_0
    iget-object v9, v6, Lq3/d;->a:Lv2/a;

    if-eqz v9, :cond_3

    if-ne v9, v5, :cond_2

    iput-object v4, v6, Lq3/d;->a:Lv2/a;

    if-eqz v8, :cond_1

    iget-boolean v4, v8, LV/H0;->J:Z

    :cond_1
    iput-boolean v7, v6, Lq3/d;->d:Z

    iput-boolean v2, v6, Lq3/d;->b:Z

    iput-boolean v2, v6, Lq3/d;->c:Z

    iput-boolean v2, v6, Lq3/d;->e:Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Attempting to unregister the wrong listener"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No listener register"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    iget v1, v0, LO/W;->L:I

    iget-object v3, v0, LO/W;->K:[Ljava/lang/Object;

    move v5, v2

    :goto_1
    if-ge v5, v1, :cond_5

    aput-object v4, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    iput v2, v0, LO/W;->L:I

    iput-boolean v2, v0, LO/W;->I:Z

    return-void
.end method
