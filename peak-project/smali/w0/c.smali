.class public final Lw0/c;
.super LP3/X4;
.source "SourceFile"


# instance fields
.field public final a:Lw0/L;

.field public final b:Lw0/L;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lw0/L;

    invoke-direct {v0}, Lw0/L;-><init>()V

    iput-object v0, p0, Lw0/c;->a:Lw0/L;

    new-instance v0, Lw0/L;

    invoke-direct {v0}, Lw0/L;-><init>()V

    iput-object v0, p0, Lw0/c;->b:Lw0/L;

    return-void
.end method
