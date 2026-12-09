.class public final Lc3/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:Lc3/d;

.field public static final b:LZ3/c;

.field public static final c:LZ3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc3/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc3/d;->a:Lc3/d;

    const-string v0, "clientType"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/d;->b:LZ3/c;

    const-string v0, "androidClientInfo"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/d;->c:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lc3/q;

    check-cast p2, LZ3/e;

    check-cast p1, Lc3/j;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lc3/p;->I:Lc3/p;

    sget-object v1, Lc3/d;->b:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    iget-object p1, p1, Lc3/j;->a:Lc3/h;

    sget-object v0, Lc3/d;->c:LZ3/c;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
