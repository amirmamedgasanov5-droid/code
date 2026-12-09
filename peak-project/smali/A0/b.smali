.class public final LA0/b;
.super LA0/a;
.source "SourceFile"

# interfaces
.implements LL4/d;


# instance fields
.field public final L:LA0/g;

.field public M:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LA0/g;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p3}, LA0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object p1, p0, LA0/b;->L:LA0/g;

    iput-object p3, p0, LA0/b;->M:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LA0/b;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, LA0/b;->M:Ljava/lang/Object;

    iput-object p1, p0, LA0/b;->M:Ljava/lang/Object;

    iget-object v1, p0, LA0/b;->L:LA0/g;

    iget-object v1, v1, LA0/g;->J:Ljava/util/Iterator;

    check-cast v1, LA0/e;

    iget-object v2, v1, LA0/e;->L:LD0/j;

    iget-object v3, p0, LA0/a;->J:Ljava/lang/Object;

    invoke-virtual {v2, v3}, LD0/j;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_2

    :cond_0
    iget-boolean v4, v1, LA0/d;->K:Z

    if-eqz v4, :cond_3

    if-eqz v4, :cond_2

    iget-object v4, v1, LA0/d;->I:[LA0/o;

    iget v5, v1, LA0/d;->J:I

    aget-object v4, v4, v5

    iget-object v5, v4, LA0/o;->I:[Ljava/lang/Object;

    iget v4, v4, LA0/o;->K:I

    aget-object v4, v5, v4

    invoke-virtual {v2, v3, p1}, LD0/j;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_0

    :cond_1
    move v3, p1

    :goto_0
    iget-object v5, v2, LD0/j;->J:LA0/n;

    invoke-virtual {v1, v3, v5, v4, p1}, LA0/e;->c(ILA0/n;Ljava/lang/Object;I)V

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1

    :cond_3
    invoke-virtual {v2, v3, p1}, LD0/j;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    iget p1, v2, LD0/j;->L:I

    iput p1, v1, LA0/e;->O:I

    :goto_2
    return-object v0
.end method
