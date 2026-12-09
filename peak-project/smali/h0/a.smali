.class public final Lh0/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LO/H;

.field public final b:LO/H;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LO/H;

    invoke-direct {v0}, LO/H;-><init>()V

    iput-object v0, p0, Lh0/a;->a:LO/H;

    new-instance v0, LO/H;

    invoke-direct {v0}, LO/H;-><init>()V

    iput-object v0, p0, Lh0/a;->b:LO/H;

    return-void
.end method
