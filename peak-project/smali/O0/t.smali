.class public final LO0/t;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LO0/b;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LO0/b;

    invoke-direct {v0}, LO0/b;-><init>()V

    iput-object v0, p0, LO0/t;->a:LO0/b;

    return-void
.end method


# virtual methods
.method public final a()LO0/b;
    .locals 1

    iget-object v0, p0, LO0/t;->a:LO0/b;

    return-object v0
.end method
