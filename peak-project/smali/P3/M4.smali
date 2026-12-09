.class public abstract LP3/M4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Landroid/content/Context;)Lv1/o;
    .locals 4

    new-instance v0, Lv1/o;

    new-instance v1, LC3/b;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, LC3/b;-><init>(Landroid/content/Context;I)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    sget-object v2, Lv1/z;->a:Lv1/z;

    invoke-virtual {v2, p0}, Lv1/z;->a(Landroid/content/Context;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    new-instance v2, Lv1/c;

    invoke-direct {v2, p0}, Lv1/c;-><init>(I)V

    invoke-direct {v0, v1, v2}, Lv1/o;-><init>(LC3/b;Lv1/c;)V

    return-object v0
.end method
