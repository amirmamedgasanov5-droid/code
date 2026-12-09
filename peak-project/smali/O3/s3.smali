.class public abstract LO3/s3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;
    .locals 1

    instance-of v0, p0, Ljava/util/RandomAccess;

    if-eqz v0, :cond_0

    new-instance v0, LP3/w;

    invoke-direct {v0, p0, p1}, LP3/w;-><init>(Ljava/util/List;LP3/S7;)V

    goto :goto_0

    :cond_0
    new-instance v0, LP3/x;

    invoke-direct {v0, p0, p1}, LP3/x;-><init>(Ljava/util/List;LP3/S7;)V

    :goto_0
    return-object v0
.end method
