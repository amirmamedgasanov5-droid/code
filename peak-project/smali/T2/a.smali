.class public abstract LT2/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;

.field public static final b:LD0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LM2/d;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LM2/d;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, -0x3c32b00f

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LT2/a;->a:LD0/g;

    new-instance v0, LM2/d;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LM2/d;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, -0x2e761a6

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LT2/a;->b:LD0/g;

    return-void
.end method
