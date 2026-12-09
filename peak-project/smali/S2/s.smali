.class public final LS2/s;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:F

.field public c:F

.field public final d:J

.field public e:F


# direct methods
.method public constructor <init>(FFJLjava/lang/String;)V
    .locals 1

    const-string v0, "text"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, LS2/s;->a:Ljava/lang/String;

    iput p1, p0, LS2/s;->b:F

    iput p2, p0, LS2/s;->c:F

    iput-wide p3, p0, LS2/s;->d:J

    const p1, 0x3f666666    # 0.9f

    iput p1, p0, LS2/s;->e:F

    return-void
.end method
