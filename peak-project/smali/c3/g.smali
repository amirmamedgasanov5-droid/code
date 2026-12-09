.class public final Lc3/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:Lc3/g;

.field public static final b:LZ3/c;

.field public static final c:LZ3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc3/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc3/g;->a:Lc3/g;

    const-string v0, "networkType"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/g;->b:LZ3/c;

    const-string v0, "mobileSubtype"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/g;->c:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lc3/v;

    check-cast p2, LZ3/e;

    check-cast p1, Lc3/n;

    iget-object v0, p1, Lc3/n;->a:Lc3/u;

    sget-object v1, Lc3/g;->b:LZ3/c;

    invoke-interface {p2, v1, v0}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    sget-object v0, Lc3/g;->c:LZ3/c;

    iget-object p1, p1, Lc3/n;->b:Lc3/t;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
