.class public abstract Lq0/h0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;

.field public static final b:Lq0/g0;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, LU2/b;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, LU2/b;-><init>(I)V

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Lq0/h0;->a:Lv0/B;

    const-wide v0, 0xff4286f4L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v2, Lq0/g0;

    const v3, 0x3ecccccd    # 0.4f

    invoke-static {v0, v1, v3}, LO0/u;->b(JF)J

    move-result-wide v3

    invoke-direct {v2, v0, v1, v3, v4}, Lq0/g0;-><init>(JJ)V

    sput-object v2, Lq0/h0;->b:Lq0/g0;

    return-void
.end method
