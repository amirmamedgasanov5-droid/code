.class public abstract Lt0/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/D0;

.field public static final b:LR/D0;

.field public static final c:LR/D0;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, LR/u;

    const v1, 0x3f19999a    # 0.6f

    const v2, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v2, v1}, LR/u;-><init>(FF)V

    new-instance v1, LR/D0;

    sget-object v2, LR/y;->a:LR/u;

    const/16 v3, 0x78

    const/4 v4, 0x2

    invoke-direct {v1, v3, v2, v4}, LR/D0;-><init>(ILR/x;I)V

    sput-object v1, Lt0/e;->a:LR/D0;

    new-instance v1, LR/D0;

    const/16 v2, 0x96

    invoke-direct {v1, v2, v0, v4}, LR/D0;-><init>(ILR/x;I)V

    sput-object v1, Lt0/e;->b:LR/D0;

    new-instance v1, LR/D0;

    invoke-direct {v1, v3, v0, v4}, LR/D0;-><init>(ILR/x;I)V

    sput-object v1, Lt0/e;->c:LR/D0;

    return-void
.end method
