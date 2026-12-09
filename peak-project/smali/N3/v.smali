.class public LN3/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln/a;
.implements LE3/e;
.implements LZ0/a;
.implements LX3/d;
.implements LT3/c;
.implements Lj/n;
.implements Ll3/a;
.implements LP3/S7;
.implements Lz2/b;


# static fields
.field public static J:LN3/v;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LN3/v;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static i(Ljava/util/List;FF)LO0/F;
    .locals 15

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    const/16 v5, 0x20

    shl-long/2addr v1, v5

    const-wide v6, 0xffffffffL

    and-long/2addr v3, v6

    or-long v10, v1, v3

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    shl-long/2addr v0, v5

    and-long/2addr v2, v6

    or-long v12, v0, v2

    new-instance v0, LO0/F;

    const/4 v14, 0x0

    move-object v8, v0

    move-object v9, p0

    invoke-direct/range {v8 .. v14}, LO0/F;-><init>(Ljava/util/List;JJI)V

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    return-object p1
.end method

.method public b(Lj/h;Z)V
    .locals 0

    return-void
.end method

.method public c(Lj/h;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public d()J
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public e(Landroid/content/Context;Ljava/lang/String;LE3/c;)LE3/d;
    .locals 3

    new-instance v0, LE3/d;

    invoke-direct {v0}, LE3/d;-><init>()V

    const/4 v1, 0x1

    invoke-interface {p3, p1, p2, v1}, LE3/c;->g(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v2

    iput v2, v0, LE3/d;->b:I

    if-eqz v2, :cond_0

    iput v1, v0, LE3/d;->c:I

    goto :goto_0

    :cond_0
    invoke-interface {p3, p1, p2}, LE3/c;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    iput p1, v0, LE3/d;->a:I

    if-eqz p1, :cond_1

    const/4 p1, -0x1

    iput p1, v0, LE3/d;->c:I

    :cond_1
    :goto_0
    return-object v0
.end method

.method public f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LN3/v;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lm4/b;

    iget-object p1, p1, Li4/e;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    return-object p1

    :pswitch_0
    check-cast p1, LP3/g8;

    new-instance v6, Lm4/b;

    iget v0, p1, LP3/g8;->N:F

    iget-object v2, p1, LP3/g8;->J:Landroid/graphics/Rect;

    const/4 v5, 0x0

    iget-object v1, p1, LP3/g8;->I:Ljava/lang/String;

    iget-object v3, p1, LP3/g8;->K:Ljava/util/ArrayList;

    iget-object v4, p1, LP3/g8;->L:Ljava/lang/String;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Li4/e;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Landroid/graphics/Matrix;)V

    new-instance v0, Lj4/a;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Lj4/a;-><init>(I)V

    iget-object p1, p1, LP3/g8;->M:Ljava/util/ArrayList;

    invoke-static {p1, v0}, LO3/s3;->a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;

    return-object v6

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_0
    .end packed-switch
.end method

.method public g(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Landroid/content/pm/Signature;
    .locals 1

    const/16 v0, 0x40

    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    return-object p1
.end method

.method public h(LX3/t;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LN3/v;->I:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Li4/b;

    const-class v1, Li4/a;

    invoke-virtual {p1, v1}, LX3/t;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li4/a;

    const/4 p1, 0x0

    invoke-direct {v0, p1}, Li4/b;-><init>(I)V

    return-object v0

    :pswitch_0
    new-instance p1, Li4/h;

    invoke-direct {p1}, Li4/h;-><init>()V

    return-object p1

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_0
    .end packed-switch
.end method

.method public m(ILjava/io/Serializable;)V
    .locals 0

    return-void
.end method

.method public o()V
    .locals 0

    return-void
.end method

.method public onFailure(Ljava/lang/Exception;)V
    .locals 2

    const-string v0, "OptionalModuleUtils"

    const-string v1, "Failed to request modules install request"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
