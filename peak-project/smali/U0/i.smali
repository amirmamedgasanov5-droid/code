.class public final LU0/i;
.super LU0/A;
.source "SourceFile"


# static fields
.field public static final c:LU0/i;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LU0/i;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v2, v1, v1}, LU0/A;-><init>(IZZ)V

    sput-object v0, LU0/i;->c:LU0/i;

    return-void
.end method
