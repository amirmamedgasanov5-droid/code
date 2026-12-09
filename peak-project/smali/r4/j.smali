.class public final Lr4/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LK4/a;

.field public b:LO0/P;

.field public c:LO0/q;

.field public d:J

.field public e:LD1/m;

.field public f:Ljava/lang/Float;

.field public final g:Lr4/i;


# direct methods
.method public constructor <init>(LK4/a;)V
    .locals 2

    const-string v0, "shapeBlock"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr4/j;->a:LK4/a;

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v0, p0, Lr4/j;->d:J

    new-instance p1, Lr4/i;

    invoke-direct {p1, p0}, Lr4/i;-><init>(Lr4/j;)V

    iput-object p1, p0, Lr4/j;->g:Lr4/i;

    return-void
.end method
