.class public final Lz/O;
.super Lz/d0;
.source "SourceFile"


# direct methods
.method public static a()Lz/O;
    .locals 2

    new-instance v0, Lz/O;

    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    invoke-direct {v0, v1}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    return-object v0
.end method
