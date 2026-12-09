.class public final LY2/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:J

.field public final b:J

.field public final c:J

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(JJJLjava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, LY2/k;->a:J

    iput-wide p3, p0, LY2/k;->b:J

    iput-wide p5, p0, LY2/k;->c:J

    iput-object p7, p0, LY2/k;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 1

    iget-object v0, p0, LY2/k;->d:Ljava/lang/Object;

    return-object v0
.end method
