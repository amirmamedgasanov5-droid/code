.class public final Ln2/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln2/x;


# instance fields
.field public final a:I

.field public final synthetic b:Ln2/z;


# direct methods
.method public constructor <init>(Ln2/z;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/y;->b:Ln2/z;

    iput p2, p0, Ln2/y;->a:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .locals 3

    iget-object v0, p0, Ln2/y;->b:Ln2/z;

    iget-object v1, v0, Ln2/z;->w:Ln2/n;

    iget v2, p0, Ln2/y;->a:I

    if-eqz v1, :cond_0

    if-gez v2, :cond_0

    invoke-virtual {v1}, Ln2/n;->m()Ln2/z;

    move-result-object v1

    invoke-virtual {v1}, Ln2/z;->M()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v2, v1}, Ln2/z;->N(Ljava/util/ArrayList;Ljava/util/ArrayList;II)Z

    move-result p1

    return p1
.end method
