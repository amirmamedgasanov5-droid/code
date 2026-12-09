.class public final LL/o;
.super Lx/G;
.source "SourceFile"


# static fields
.field public static final c:Landroid/graphics/PointF;


# instance fields
.field public final a:LL/f;

.field public b:Landroid/graphics/Matrix;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/graphics/PointF;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    sput-object v0, LL/o;->c:Landroid/graphics/PointF;

    return-void
.end method

.method public constructor <init>(LL/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL/o;->a:LL/f;

    return-void
.end method
