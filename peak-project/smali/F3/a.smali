.class public abstract LF3/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lr3/c;

.field public static final b:Lr3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lr3/c;

    const-string v1, "is_user_verifying_platform_authenticator_available_for_credential"

    const-wide/16 v2, 0x1

    invoke-direct {v0, v1, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    sput-object v0, LF3/a;->a:Lr3/c;

    new-instance v0, Lr3/c;

    const-string v1, "is_user_verifying_platform_authenticator_available"

    invoke-direct {v0, v1, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    sput-object v0, LF3/a;->b:Lr3/c;

    return-void
.end method
