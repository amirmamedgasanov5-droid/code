.class public final Lc3/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:Lc3/e;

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

    new-instance v0, Lc3/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc3/e;->a:Lc3/e;

    const-string v0, "eventTimeMs"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/e;->b:LZ3/c;

    const-string v0, "eventCode"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/e;->c:LZ3/c;

    const-string v0, "eventUptimeMs"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/e;->d:LZ3/c;

    const-string v0, "sourceExtension"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/e;->e:LZ3/c;

    const-string v0, "sourceExtensionJsonProto3"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/e;->f:LZ3/c;

    const-string v0, "timezoneOffsetSeconds"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/e;->g:LZ3/c;

    const-string v0, "networkConnectionInfo"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/e;->h:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    check-cast p1, Lc3/r;

    check-cast p2, LZ3/e;

    check-cast p1, Lc3/k;

    iget-wide v0, p1, Lc3/k;->a:J

    sget-object v2, Lc3/e;->b:LZ3/c;

    invoke-interface {p2, v2, v0, v1}, LZ3/e;->c(LZ3/c;J)LZ3/e;

    iget-object v0, p1, Lc3/k;->b:Ljava/lang/Integer;

    sget-object v1, Lc3/e;->c:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, Lc3/e;->d:LZ3/c;

    iget-wide v1, p1, Lc3/k;->c:J

    invoke-interface {p2, v0, v1, v2}, LZ3/e;->c(LZ3/c;J)LZ3/e;

    sget-object v0, Lc3/e;->e:LZ3/c;

    iget-object v1, p1, Lc3/k;->d:[B

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, Lc3/e;->f:LZ3/c;

    iget-object v1, p1, Lc3/k;->e:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, Lc3/e;->g:LZ3/c;

    iget-wide v1, p1, Lc3/k;->f:J

    invoke-interface {p2, v0, v1, v2}, LZ3/e;->c(LZ3/c;J)LZ3/e;

    sget-object v0, Lc3/e;->h:LZ3/c;

    iget-object p1, p1, Lc3/k;->g:Lc3/n;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
