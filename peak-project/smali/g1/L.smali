.class public abstract Lg1/L;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD1/d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, LO3/y;->a()LD1/d;

    move-result-object v0

    sput-object v0, Lg1/L;->a:LD1/d;

    return-void
.end method

.method public static final a(Lg1/I;)Lg1/s0;
    .locals 0

    iget-object p0, p0, Lg1/I;->U:Lh1/v;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "LayoutNode should be attached to an owner"

    invoke-static {p0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p0

    throw p0
.end method
