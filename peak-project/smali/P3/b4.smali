.class public final LP3/b4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:LP3/b4;

.field public static final b:LZ3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LP3/b4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LP3/b4;->a:LP3/b4;

    new-instance v0, LP3/I;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LP3/I;-><init>(I)V

    const-class v1, LP3/L;

    invoke-static {v1, v0}, LA/f;->q(Ljava/lang/Class;LP3/I;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v1, LZ3/c;

    invoke-static {v0}, LA/f;->r(Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v0

    const-string v2, "errorCode"

    invoke-direct {v1, v2, v0}, LZ3/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    sput-object v1, LP3/b4;->b:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    check-cast p1, LP3/c7;

    check-cast p2, LZ3/e;

    iget-object p1, p1, LP3/c7;->a:LP3/C5;

    sget-object v0, LP3/b4;->b:LZ3/c;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
