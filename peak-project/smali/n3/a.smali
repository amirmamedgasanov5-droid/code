.class public abstract Ln3/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lk/t;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LN3/v;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    new-instance v1, LJ3/b;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, LJ3/b;-><init>(I)V

    new-instance v2, Lk/t;

    const-string v3, "Auth.GOOGLE_SIGN_IN_API"

    invoke-direct {v2, v3, v1, v0}, Lk/t;-><init>(Ljava/lang/String;LJ3/b;LN3/v;)V

    sput-object v2, Ln3/a;->a:Lk/t;

    return-void
.end method
