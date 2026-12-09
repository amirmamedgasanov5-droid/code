.class public final LS2/r;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LS2/q;

.field public b:F

.field public c:F


# direct methods
.method public constructor <init>(LS2/q;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS2/r;->a:LS2/q;

    iput p2, p0, LS2/r;->b:F

    const/high16 p1, -0x3ee00000    # -10.0f

    iput p1, p0, LS2/r;->c:F

    return-void
.end method
