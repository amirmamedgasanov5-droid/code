.class public abstract LJ3/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lr3/c;

.field public static final b:Lr3/c;

.field public static final c:Lr3/c;

.field public static final d:[Lr3/c;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lr3/c;

    const-string v1, "auth_api_credentials_begin_sign_in"

    const-wide/16 v2, 0x9

    invoke-direct {v0, v1, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v1, Lr3/c;

    const-string v2, "auth_api_credentials_sign_out"

    const-wide/16 v3, 0x2

    invoke-direct {v1, v2, v3, v4}, Lr3/c;-><init>(Ljava/lang/String;J)V

    sput-object v1, LJ3/g;->a:Lr3/c;

    new-instance v2, Lr3/c;

    const-string v3, "auth_api_credentials_authorize"

    const-wide/16 v4, 0x1

    invoke-direct {v2, v3, v4, v5}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v3, Lr3/c;

    const-string v6, "auth_api_credentials_revoke_access"

    invoke-direct {v3, v6, v4, v5}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v4, Lr3/c;

    const-string v5, "auth_api_credentials_save_password"

    const-wide/16 v6, 0x4

    invoke-direct {v4, v5, v6, v7}, Lr3/c;-><init>(Ljava/lang/String;J)V

    sput-object v4, LJ3/g;->b:Lr3/c;

    new-instance v5, Lr3/c;

    const-string v6, "auth_api_credentials_get_sign_in_intent"

    const-wide/16 v7, 0x6

    invoke-direct {v5, v6, v7, v8}, Lr3/c;-><init>(Ljava/lang/String;J)V

    sput-object v5, LJ3/g;->c:Lr3/c;

    new-instance v6, Lr3/c;

    const-string v7, "auth_api_credentials_save_account_linking_token"

    const-wide/16 v8, 0x3

    invoke-direct {v6, v7, v8, v9}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v7, Lr3/c;

    const-string v10, "auth_api_credentials_get_phone_number_hint_intent"

    invoke-direct {v7, v10, v8, v9}, Lr3/c;-><init>(Ljava/lang/String;J)V

    filled-new-array/range {v0 .. v7}, [Lr3/c;

    move-result-object v0

    sput-object v0, LJ3/g;->d:[Lr3/c;

    return-void
.end method
