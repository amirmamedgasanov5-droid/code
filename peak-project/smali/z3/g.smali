.class public final Lz3/g;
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

    new-instance v1, LJ3/b;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, LJ3/b;-><init>(I)V

    new-instance v2, Lk/t;

    const-string v3, "ModuleInstall.API"

    invoke-direct {v2, v3, v1, v0}, Lk/t;-><init>(Ljava/lang/String;LJ3/b;LN3/v;)V

    sput-object v2, Lz3/g;->k:Lk/t;

    return-void
.end method
