.class public abstract Lq0/J;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/o;

.field public static final b:LR/E0;

.field public static final c:J

.field public static final d:LR/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, LR/o;

    const/high16 v1, 0x7fc00000    # Float.NaN

    invoke-direct {v0, v1, v1}, LR/o;-><init>(FF)V

    sput-object v0, Lq0/J;->a:LR/o;

    new-instance v0, Lf0/i0;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lf0/i0;-><init>(I)V

    new-instance v1, Lf0/i0;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, Lf0/i0;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, Lq0/J;->b:LR/E0;

    const v0, 0x3c23d70a    # 0.01f

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v3, v0

    const/16 v0, 0x20

    shl-long v0, v1, v0

    const-wide v5, 0xffffffffL

    and-long v2, v3, v5

    or-long/2addr v0, v2

    sput-wide v0, Lq0/J;->c:J

    new-instance v2, LR/i0;

    new-instance v3, LN0/b;

    invoke-direct {v3, v0, v1}, LN0/b;-><init>(J)V

    invoke-direct {v2, v3}, LR/i0;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lq0/J;->d:LR/i0;

    return-void
.end method
