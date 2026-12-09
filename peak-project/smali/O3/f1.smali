.class public final LO3/f1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:LO3/f1;

.field public static final b:LZ3/c;

.field public static final c:LZ3/c;

.field public static final d:LZ3/c;

.field public static final e:LZ3/c;

.field public static final f:LZ3/c;

.field public static final g:LZ3/c;

.field public static final h:LZ3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LO3/f1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LO3/f1;->a:LO3/f1;

    new-instance v0, LO3/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LO3/a;-><init>(I)V

    const-class v1, LO3/e;

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "durationMs"

    invoke-direct {v2, v3, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v2, LO3/f1;->b:LZ3/c;

    new-instance v0, LO3/a;

    const/4 v2, 0x2

    invoke-direct {v0, v2}, LO3/a;-><init>(I)V

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "imageSource"

    invoke-direct {v2, v3, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v2, LO3/f1;->c:LZ3/c;

    new-instance v0, LO3/a;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, LO3/a;-><init>(I)V

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "imageFormat"

    invoke-direct {v2, v3, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v2, LO3/f1;->d:LZ3/c;

    new-instance v0, LO3/a;

    const/4 v2, 0x4

    invoke-direct {v0, v2}, LO3/a;-><init>(I)V

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "imageByteSize"

    invoke-direct {v2, v3, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v2, LO3/f1;->e:LZ3/c;

    new-instance v0, LO3/a;

    const/4 v2, 0x5

    invoke-direct {v0, v2}, LO3/a;-><init>(I)V

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "imageWidth"

    invoke-direct {v2, v3, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v2, LO3/f1;->f:LZ3/c;

    new-instance v0, LO3/a;

    const/4 v2, 0x6

    invoke-direct {v0, v2}, LO3/a;-><init>(I)V

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "imageHeight"

    invoke-direct {v2, v3, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v2, LO3/f1;->g:LZ3/c;

    new-instance v0, LO3/a;

    const/4 v2, 0x7

    invoke-direct {v0, v2}, LO3/a;-><init>(I)V

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v1, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v2, "rotationDegrees"

    invoke-direct {v1, v2, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v1, LO3/f1;->h:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    check-cast p1, LO3/k3;

    check-cast p2, LZ3/e;

    iget-object v0, p1, LO3/k3;->a:Ljava/lang/Long;

    sget-object v1, LO3/f1;->b:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, LO3/f1;->c:LZ3/c;

    iget-object v1, p1, LO3/k3;->b:LO3/j3;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, LO3/f1;->d:LZ3/c;

    iget-object v1, p1, LO3/k3;->c:LO3/d3;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, LO3/f1;->e:LZ3/c;

    iget-object v1, p1, LO3/k3;->d:Ljava/lang/Integer;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, LO3/f1;->f:LZ3/c;

    iget-object v1, p1, LO3/k3;->e:Ljava/lang/Integer;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, LO3/f1;->g:LZ3/c;

    iget-object v1, p1, LO3/k3;->f:Ljava/lang/Integer;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, LO3/f1;->h:LZ3/c;

    iget-object p1, p1, LO3/k3;->g:Ljava/lang/Integer;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
