.class public final Le1/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Le1/S;

.field public static final b:Le1/S;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Le1/S;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Le1/S;-><init>(I)V

    sput-object v0, Le1/i;->a:Le1/S;

    new-instance v0, Le1/S;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Le1/S;-><init>(I)V

    sput-object v0, Le1/i;->b:Le1/S;

    return-void
.end method
