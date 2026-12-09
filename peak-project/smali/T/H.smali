.class public final LT/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LT/g0;


# static fields
.field public static final a:LT/H;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LT/H;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LT/H;->a:LT/H;

    return-void
.end method


# virtual methods
.method public final b(LW/i;)Lg1/m;
    .locals 1

    new-instance v0, LT/G;

    invoke-direct {v0, p1}, LT/G;-><init>(LW/i;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final hashCode()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method
