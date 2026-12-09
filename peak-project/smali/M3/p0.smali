.class public final LM3/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LM3/o0;


# static fields
.field public static final a:LM3/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, LM3/p;->K:I

    sget-object v0, LM3/A;->Q:[Ljava/lang/Object;

    new-instance v0, LM3/E;

    const-string v1, "FIDO"

    invoke-direct {v0, v1}, LM3/E;-><init>(Ljava/lang/Object;)V

    new-instance v0, LM3/b;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v1}, LM3/b;-><init>(Ljava/lang/Object;)V

    sput-object v0, LM3/p0;->a:LM3/b;

    return-void
.end method
