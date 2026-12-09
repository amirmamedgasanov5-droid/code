.class public final LS2/n;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LS2/o;

.field public b:F

.field public c:F

.field public d:F

.field public final e:F

.field public f:F

.field public final g:F

.field public h:Z


# direct methods
.method public constructor <init>(LS2/o;FFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS2/n;->a:LS2/o;

    iput p2, p0, LS2/n;->b:F

    const/high16 p1, -0x3ee00000    # -10.0f

    iput p1, p0, LS2/n;->c:F

    iput p3, p0, LS2/n;->d:F

    iput p4, p0, LS2/n;->e:F

    sget-object p1, LN4/d;->I:LN4/c;

    invoke-virtual {p1}, LN4/c;->e()F

    move-result p1

    const p2, 0x40c8f5c3    # 6.28f

    mul-float/2addr p1, p2

    iput p1, p0, LS2/n;->g:F

    return-void
.end method
