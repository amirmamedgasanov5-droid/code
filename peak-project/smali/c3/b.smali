.class public final Lc3/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:Lc3/b;

.field public static final b:LZ3/c;

.field public static final c:LZ3/c;

.field public static final d:LZ3/c;

.field public static final e:LZ3/c;

.field public static final f:LZ3/c;

.field public static final g:LZ3/c;

.field public static final h:LZ3/c;

.field public static final i:LZ3/c;

.field public static final j:LZ3/c;

.field public static final k:LZ3/c;

.field public static final l:LZ3/c;

.field public static final m:LZ3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc3/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc3/b;->a:Lc3/b;

    const-string v0, "sdkVersion"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->b:LZ3/c;

    const-string v0, "model"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->c:LZ3/c;

    const-string v0, "hardware"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->d:LZ3/c;

    const-string v0, "device"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->e:LZ3/c;

    const-string v0, "product"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->f:LZ3/c;

    const-string v0, "osBuild"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->g:LZ3/c;

    const-string v0, "manufacturer"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->h:LZ3/c;

    const-string v0, "fingerprint"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->i:LZ3/c;

    const-string v0, "locale"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->j:LZ3/c;

    const-string v0, "country"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->k:LZ3/c;

    const-string v0, "mccMnc"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->l:LZ3/c;

    const-string v0, "applicationBuild"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/b;->m:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lc3/a;

    check-cast p2, LZ3/e;

    check-cast p1, Lc3/h;

    iget-object v0, p1, Lc3/h;->a:Ljava/lang/Integer;

    sget-object v1, Lc3/b;->b:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->b:Ljava/lang/String;

    sget-object v1, Lc3/b;->c:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->c:Ljava/lang/String;

    sget-object v1, Lc3/b;->d:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->d:Ljava/lang/String;

    sget-object v1, Lc3/b;->e:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->e:Ljava/lang/String;

    sget-object v1, Lc3/b;->f:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->f:Ljava/lang/String;

    sget-object v1, Lc3/b;->g:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->g:Ljava/lang/String;

    sget-object v1, Lc3/b;->h:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->h:Ljava/lang/String;

    sget-object v1, Lc3/b;->i:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->i:Ljava/lang/String;

    sget-object v1, Lc3/b;->j:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->j:Ljava/lang/String;

    sget-object v1, Lc3/b;->k:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object v0, p1, Lc3/h;->k:Ljava/lang/String;

    sget-object v1, Lc3/b;->l:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object p1, p1, Lc3/h;->l:Ljava/lang/String;

    sget-object v0, Lc3/b;->m:LZ3/c;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
