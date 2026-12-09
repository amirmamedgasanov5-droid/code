.class public final LH3/a;
.super Ls3/f;
.source "SourceFile"


# static fields
.field public static final k:Lk/t;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LN3/v;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    new-instance v1, Lk/t;

    new-instance v2, LJ3/b;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, LJ3/b;-><init>(I)V

    const-string v3, "Fido.FIDO2_API"

    invoke-direct {v1, v3, v2, v0}, Lk/t;-><init>(Ljava/lang/String;LJ3/b;LN3/v;)V

    sput-object v1, LH3/a;->k:Lk/t;

    return-void
.end method
