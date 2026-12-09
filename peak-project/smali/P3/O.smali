.class public final LP3/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La4/a;


# static fields
.field public static final d:LP3/M;


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Ljava/util/HashMap;

.field public final c:LP3/M;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LP3/M;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LP3/M;-><init>(I)V

    sput-object v0, LP3/O;->d:LP3/M;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, LP3/O;->a:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, LP3/O;->b:Ljava/util/HashMap;

    sget-object v0, LP3/O;->d:LP3/M;

    iput-object v0, p0, LP3/O;->c:LP3/M;

    return-void
.end method

.method public constructor <init>(Ljava/util/HashMap;Ljava/util/HashMap;LP3/M;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/O;->a:Ljava/util/HashMap;

    iput-object p2, p0, LP3/O;->b:Ljava/util/HashMap;

    iput-object p3, p0, LP3/O;->c:LP3/M;

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Class;LZ3/d;)La4/a;
    .locals 1

    iget-object v0, p0, LP3/O;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, LP3/O;->b:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public b(LP3/E5;)[B
    .locals 6

    const-class v0, LP3/E5;

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :try_start_0
    new-instance v2, LP3/N;

    iget-object v3, p0, LP3/O;->a:Ljava/util/HashMap;

    iget-object v4, p0, LP3/O;->b:Ljava/util/HashMap;

    iget-object v5, p0, LP3/O;->c:LP3/M;

    invoke-direct {v2, v1, v3, v4, v5}, LP3/N;-><init>(Ljava/io/ByteArrayOutputStream;Ljava/util/HashMap;Ljava/util/HashMap;LP3/M;)V

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LZ3/d;

    if-eqz v3, :cond_0

    invoke-interface {v3, p1, v2}, LZ3/a;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, LZ3/b;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "No encoder for "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1
.end method
