.class public final Lw3/b;
.super Ls3/f;
.source "SourceFile"


# static fields
.field public static final k:Lk/t;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LN3/v;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    new-instance v1, LJ3/b;

    const/4 v2, 0x7

    invoke-direct {v1, v2}, LJ3/b;-><init>(I)V

    new-instance v2, Lk/t;

    const-string v3, "ClientTelemetry.API"

    invoke-direct {v2, v3, v1, v0}, Lk/t;-><init>(Ljava/lang/String;LJ3/b;LN3/v;)V

    sput-object v2, Lw3/b;->k:Lk/t;

    return-void
.end method


# virtual methods
.method public final c(Lu3/j;)LT3/j;
    .locals 3

    invoke-static {}, Lt3/l;->b()Lt3/l;

    move-result-object v0

    sget-object v1, LK3/b;->a:Lr3/c;

    filled-new-array {v1}, [Lr3/c;

    move-result-object v1

    iput-object v1, v0, Lt3/l;->a:[Lr3/c;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lt3/l;->b:Z

    new-instance v1, Lq3/i;

    const/16 v2, 0x1d

    invoke-direct {v1, v2, p1}, Lq3/i;-><init>(ILjava/lang/Object;)V

    iput-object v1, v0, Lt3/l;->d:Ljava/lang/Object;

    invoke-virtual {v0}, Lt3/l;->a()Lt3/l;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Ls3/f;->b(ILt3/l;)LT3/j;

    move-result-object p1

    return-object p1
.end method
