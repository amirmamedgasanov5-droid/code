.class public final Ln2/i;
.super LP3/Y;
.source "SourceFile"


# instance fields
.field public final synthetic I:Ln2/l;

.field public final synthetic J:Ln2/j;


# direct methods
.method public constructor <init>(Ln2/j;Ln2/l;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/i;->J:Ln2/j;

    iput-object p2, p0, Ln2/i;->I:Ln2/l;

    return-void
.end method


# virtual methods
.method public final e(I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Ln2/i;->I:Ln2/l;

    invoke-virtual {v0}, Ln2/l;->g()Z

    iget-object v0, p0, Ln2/i;->J:Ln2/j;

    iget-object v0, v0, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public final g()Z
    .locals 1

    iget-object v0, p0, Ln2/i;->I:Ln2/l;

    invoke-virtual {v0}, Ln2/l;->g()Z

    iget-object v0, p0, Ln2/i;->J:Ln2/j;

    iget-boolean v0, v0, Ln2/j;->N0:Z

    return v0
.end method
