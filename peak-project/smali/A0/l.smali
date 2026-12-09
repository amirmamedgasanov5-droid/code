.class public final LA0/l;
.super Ly4/a;
.source "SourceFile"


# instance fields
.field public final I:LA0/c;


# direct methods
.method public constructor <init>(LA0/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LA0/l;->I:LA0/c;

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 1

    iget-object v0, p0, LA0/l;->I:LA0/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, v0, LA0/c;->J:I

    return v0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, LA0/l;->I:LA0/c;

    invoke-virtual {v0, p1}, Ly4/e;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 7

    new-instance v0, LA0/k;

    iget-object v1, p0, LA0/l;->I:LA0/c;

    const/16 v2, 0x8

    new-array v3, v2, [LA0/o;

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    new-instance v5, LA0/p;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, LA0/p;-><init>(I)V

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, v1, LA0/c;->I:LA0/n;

    invoke-direct {v0, v1, v3}, LA0/d;-><init>(LA0/n;[LA0/o;)V

    return-object v0
.end method
