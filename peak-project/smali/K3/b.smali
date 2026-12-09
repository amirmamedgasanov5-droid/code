.class public abstract LK3/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lr3/c;

.field public static final b:[Lr3/c;

.field public static final c:Lr3/c;

.field public static final d:[Lr3/c;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 4

    new-instance v0, Lr3/c;

    const-string v1, "CLIENT_TELEMETRY"

    const-wide/16 v2, 0x1

    invoke-direct {v0, v1, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    sput-object v0, LK3/b;->a:Lr3/c;

    filled-new-array {v0}, [Lr3/c;

    move-result-object v0

    sput-object v0, LK3/b;->b:[Lr3/c;

    new-instance v0, Lr3/c;

    const-string v1, "moduleinstall"

    const-wide/16 v2, 0x7

    invoke-direct {v0, v1, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    sput-object v0, LK3/b;->c:Lr3/c;

    filled-new-array {v0}, [Lr3/c;

    move-result-object v0

    sput-object v0, LK3/b;->d:[Lr3/c;

    return-void
.end method
