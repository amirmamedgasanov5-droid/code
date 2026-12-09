.class public final LP3/c4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:LP3/c4;

.field public static final b:LZ3/c;

.field public static final c:LZ3/c;

.field public static final d:LZ3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LP3/c4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LP3/c4;->a:LP3/c4;

    new-instance v0, LP3/I;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LP3/I;-><init>(I)V

    const-class v1, LP3/L;

    invoke-static {v1, v0}, LA/f;->q(Ljava/lang/Class;LP3/I;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "inferenceCommonLogEvent"

    invoke-direct {v2, v3, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v2, LP3/c4;->b:LZ3/c;

    new-instance v0, LP3/I;

    const/4 v2, 0x2

    invoke-direct {v0, v2}, LP3/I;-><init>(I)V

    invoke-static {v1, v0}, LA/f;->q(Ljava/lang/Class;LP3/I;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "imageInfo"

    invoke-direct {v2, v3, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v2, LP3/c4;->c:LZ3/c;

    new-instance v0, LP3/I;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, LP3/I;-><init>(I)V

    invoke-static {v1, v0}, LA/f;->q(Ljava/lang/Class;LP3/I;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v1, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v2, "recognizerOptions"

    invoke-direct {v1, v2, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v1, LP3/c4;->d:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    check-cast p1, LP3/d7;

    check-cast p2, LZ3/e;

    iget-object v0, p1, LP3/d7;->a:LP3/t5;

    sget-object v1, LP3/c4;->b:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, LP3/c4;->c:LZ3/c;

    iget-object v1, p1, LP3/d7;->b:LP3/p5;

    invoke-interface {p2, v0, v1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, LP3/c4;->d:LZ3/c;

    iget-object p1, p1, LP3/d7;->c:LP3/f7;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
