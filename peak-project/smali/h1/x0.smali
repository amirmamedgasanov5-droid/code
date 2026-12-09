.class public final Lh1/x0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lo0/v;

.field public final b:LH1/G;

.field public final c:Ljava/lang/Object;

.field public final d:Lx0/b;

.field public e:Z


# direct methods
.method public constructor <init>(Lo0/v;LH1/G;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/x0;->a:Lo0/v;

    iput-object p2, p0, Lh1/x0;->b:LH1/G;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/x0;->c:Ljava/lang/Object;

    new-instance p1, Lx0/b;

    const/16 p2, 0x10

    new-array p2, p2, [Lg1/I0;

    invoke-direct {p1, p2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lh1/x0;->d:Lx0/b;

    return-void
.end method
