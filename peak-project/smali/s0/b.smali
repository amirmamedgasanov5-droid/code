.class public abstract Ls0/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LY/c0;

.field public static final b:F

.field public static final c:F


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x18

    int-to-float v0, v0

    const/16 v1, 0x8

    int-to-float v1, v1

    new-instance v2, LY/c0;

    invoke-direct {v2, v0, v1, v0, v1}, LY/c0;-><init>(FFFF)V

    const/16 v2, 0x10

    int-to-float v2, v2

    invoke-static {v2, v1, v0, v1}, Landroidx/compose/foundation/layout/b;->b(FFFF)LY/c0;

    const/16 v0, 0xc

    int-to-float v0, v0

    new-instance v3, LY/c0;

    invoke-direct {v3, v0, v1, v0, v1}, LY/c0;-><init>(FFFF)V

    sput-object v3, Ls0/b;->a:LY/c0;

    invoke-static {v0, v1, v2, v1}, Landroidx/compose/foundation/layout/b;->b(FFFF)LY/c0;

    const/16 v0, 0x3a

    int-to-float v0, v0

    sput v0, Ls0/b;->b:F

    const/16 v0, 0x28

    int-to-float v0, v0

    sput v0, Ls0/b;->c:F

    sget v0, Lu0/d;->a:I

    return-void
.end method
