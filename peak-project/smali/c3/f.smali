.class public final Lc3/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:Lc3/f;

.field public static final b:LZ3/c;

.field public static final c:LZ3/c;

.field public static final d:LZ3/c;

.field public static final e:LZ3/c;

.field public static final f:LZ3/c;

.field public static final g:LZ3/c;

.field public static final h:LZ3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc3/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc3/f;->a:Lc3/f;

    const-string v0, "requestTimeMs"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/f;->b:LZ3/c;

    const-string v0, "requestUptimeMs"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/f;->c:LZ3/c;

    const-string v0, "clientInfo"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/f;->d:LZ3/c;

    const-string v0, "logSource"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/f;->e:LZ3/c;

    const-string v0, "logSourceName"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/f;->f:LZ3/c;

    const-string v0, "logEvent"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/f;->g:LZ3/c;

    const-string v0, "qosTier"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/f;->h:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    check-cast p1, Lc3/s;

    check-cast p2, LZ3/e;

    check-cast p1, Lc3/l;

    iget-wide v0, p1, Lc3/l;->a:J

    sget-object v2, Lc3/f;->b:LZ3/c;

    invoke-interface {p2, v2, v0, v1}, LZ3/e;->c(LZ3/c;J)LZ3/e;

    iget-wide v0, p1, Lc3/l;->b:J

    sget-object v2, Lc3/f;->c:LZ3/c;

    invoke-interface {p2, v2, v0, v1}, LZ3/e;->c(LZ3/c;J)LZ3/e;

    iget-object v0, p1, Lc3/l;->c:Lc3/j;

    sget-object v1, Lc3/f;->d:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, Lc3/f;->e:LZ3/c;

    iget-object v1, p1, Lc3/l;->d:Ljava/lang/Integer;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, Lc3/f;->f:LZ3/c;

    iget-object v1, p1, Lc3/l;->e:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object p1, p1, Lc3/l;->f:Ljava/util/ArrayList;

    sget-object v0, Lc3/f;->g:LZ3/c;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object p1, Lc3/w;->I:Lc3/w;

    sget-object v0, Lc3/f;->h:LZ3/c;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
