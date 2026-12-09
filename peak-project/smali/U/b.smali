.class public abstract LU/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, LU/a;->I:LU/a;

    new-instance v1, LD0/g;

    const v2, -0x152b71e6

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LU/b;->a:LD0/g;

    return-void
.end method
