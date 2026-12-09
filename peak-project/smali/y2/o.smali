.class public final Ly2/o;
.super Lx2/w;
.source "SourceFile"

# interfaces
.implements Lx2/d;


# instance fields
.field public final R:LH1/D;

.field public final S:LD0/g;


# direct methods
.method public constructor <init>(Ly2/p;)V
    .locals 2

    sget-object v0, Ly2/e;->a:LD0/g;

    new-instance v1, LH1/D;

    invoke-direct {v1}, LH1/D;-><init>()V

    invoke-direct {p0, p1}, Lx2/w;-><init>(Lx2/M;)V

    iput-object v1, p0, Ly2/o;->R:LH1/D;

    iput-object v0, p0, Ly2/o;->S:LD0/g;

    return-void
.end method
