.class public final LD0/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/x0;


# instance fields
.field public final I:Ljava/util/Set;

.field public final J:Lx0/b;


# direct methods
.method public constructor <init>(Ljava/util/Set;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LD0/i;->I:Ljava/util/Set;

    new-instance p1, Lx0/b;

    const/16 v0, 0x10

    new-array v0, v0, [Lv0/y0;

    invoke-direct {p1, v0}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, LD0/i;->J:Lx0/b;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    return-void
.end method

.method public final b()V
    .locals 5

    iget-object v0, p0, LD0/i;->J:Lx0/b;

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v3, v1, v2

    check-cast v3, Lv0/y0;

    iget-object v3, v3, Lv0/y0;->a:Lv0/x0;

    iget-object v4, p0, LD0/i;->I:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v3}, Lv0/x0;->b()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 0

    return-void
.end method
