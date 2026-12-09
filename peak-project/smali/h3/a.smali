.class public final Lh3/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh3/b;


# static fields
.field public static final f:Ljava/util/logging/Logger;


# instance fields
.field public final a:Li3/d;

.field public final b:Ljava/util/concurrent/Executor;

.field public final c:Le3/f;

.field public final d:Lj3/c;

.field public final e:Lk3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Ld3/h;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lh3/a;->f:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Le3/f;Li3/d;Lj3/c;Lk3/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/a;->b:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Lh3/a;->c:Le3/f;

    iput-object p3, p0, Lh3/a;->a:Li3/d;

    iput-object p4, p0, Lh3/a;->d:Lj3/c;

    iput-object p5, p0, Lh3/a;->e:Lk3/c;

    return-void
.end method
