.class public abstract LN4/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final I:LN4/c;

.field public static final J:LN4/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LN4/c;

    invoke-direct {v0}, LN4/d;-><init>()V

    sput-object v0, LN4/d;->I:LN4/c;

    sget-object v0, LH4/a;->a:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, LN4/b;

    invoke-direct {v0}, LN4/b;-><init>()V

    goto :goto_1

    :cond_1
    :goto_0
    new-instance v0, LO4/a;

    invoke-direct {v0}, LN4/d;-><init>()V

    :goto_1
    sput-object v0, LN4/d;->J:LN4/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()I
.end method

.method public b()I
    .locals 2

    :cond_0
    invoke-virtual {p0}, LN4/d;->a()I

    move-result v0

    ushr-int/lit8 v0, v0, 0x1

    rem-int/lit8 v1, v0, 0x5

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x4

    if-ltz v0, :cond_0

    const/4 v0, 0x5

    add-int/2addr v0, v1

    return v0
.end method

.method public abstract c()J
.end method

.method public d()J
    .locals 8

    :cond_0
    invoke-virtual {p0}, LN4/d;->c()J

    move-result-wide v0

    const/4 v2, 0x1

    ushr-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    rem-long v4, v0, v2

    sub-long/2addr v0, v4

    const-wide/16 v6, 0x270f

    add-long/2addr v0, v6

    const-wide/16 v6, 0x0

    cmp-long v0, v0, v6

    if-ltz v0, :cond_0

    add-long/2addr v2, v4

    return-wide v2
.end method
