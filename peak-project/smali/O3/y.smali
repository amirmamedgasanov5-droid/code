.class public abstract LO3/y;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a()LD1/d;
    .locals 2

    new-instance v0, LD1/d;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1}, LD1/d;-><init>(FF)V

    return-object v0
.end method
