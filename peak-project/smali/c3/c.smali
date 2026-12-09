.class public final Lc3/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:Lc3/c;

.field public static final b:LZ3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc3/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc3/c;->a:Lc3/c;

    const-string v0, "logRequest"

    invoke-static {v0}, LZ3/c;->b(Ljava/lang/String;)LZ3/c;

    move-result-object v0

    sput-object v0, Lc3/c;->b:LZ3/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    check-cast p1, Lc3/o;

    check-cast p2, LZ3/e;

    check-cast p1, Lc3/i;

    iget-object p1, p1, Lc3/i;->a:Ljava/util/ArrayList;

    sget-object v0, Lc3/c;->b:LZ3/c;

    invoke-interface {p2, v0, p1}, LZ3/e;->d(LZ3/c;Ljava/lang/Object;)LZ3/e;

    return-void
.end method
