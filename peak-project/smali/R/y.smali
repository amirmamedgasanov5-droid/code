.class public abstract LR/y;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/u;

.field public static final b:LD/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LR/u;

    const v1, 0x3ecccccd    # 0.4f

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v1, v2}, LR/u;-><init>(FF)V

    sput-object v0, LR/y;->a:LR/u;

    new-instance v0, LR/u;

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2}, LR/u;-><init>(FF)V

    new-instance v0, LR/u;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, LR/u;-><init>(FF)V

    new-instance v0, LD/c;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    sput-object v0, LR/y;->b:LD/c;

    return-void
.end method
