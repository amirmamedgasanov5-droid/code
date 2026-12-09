.class public abstract LP3/N4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(ILv1/y;)Lv1/F;
    .locals 7

    new-instance v6, Lv1/F;

    new-instance v4, Lv1/x;

    const/4 v0, 0x0

    new-array v0, v0, [Lv1/w;

    invoke-direct {v4, v0}, Lv1/x;-><init>([Lv1/w;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    move v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lv1/F;-><init>(ILv1/y;ILv1/x;I)V

    return-object v6
.end method
