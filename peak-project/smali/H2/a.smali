.class public abstract LH2/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;

.field public static final b:LD0/g;

.field public static final c:LD0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LB4/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, 0xd23a1bf

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LH2/a;->a:LD0/g;

    new-instance v0, LB4/b;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, 0x6ec50292

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LH2/a;->b:LD0/g;

    new-instance v0, LB4/b;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, -0x2734cdf1

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LH2/a;->c:LD0/g;

    return-void
.end method
