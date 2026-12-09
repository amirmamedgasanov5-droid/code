.class public final Lq/F;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final i:J

.field public static final j:J


# instance fields
.field public final a:I

.field public final b:LB/k;

.field public final c:Lq/j;

.field public final d:LY/B;

.field public final e:Z

.field public f:J

.field public final g:Ljava/util/ArrayList;

.field public final h:Lq/D;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v1

    sput-wide v1, Lq/F;->i:J

    const-wide/16 v1, 0x5

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    sput-wide v0, Lq/F;->j:J

    return-void
.end method

.method public constructor <init>(ILB/k;Lq/j;ZLY/B;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-wide v0, Lq/F;->i:J

    iput-wide v0, p0, Lq/F;->f:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lq/F;->g:Ljava/util/ArrayList;

    new-instance v0, Lq/D;

    invoke-direct {v0, p0}, Lq/D;-><init>(Lq/F;)V

    iput-object v0, p0, Lq/F;->h:Lq/D;

    iput p1, p0, Lq/F;->a:I

    iput-object p2, p0, Lq/F;->b:LB/k;

    iput-object p3, p0, Lq/F;->c:Lq/j;

    iput-boolean p4, p0, Lq/F;->e:Z

    iput-object p5, p0, Lq/F;->d:LY/B;

    return-void
.end method
