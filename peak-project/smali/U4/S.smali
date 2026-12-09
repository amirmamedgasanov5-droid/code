.class public final LU4/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU4/T;


# instance fields
.field public final I:LU4/j0;


# direct methods
.method public constructor <init>(LU4/j0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU4/S;->I:LU4/j0;

    return-void
.end method


# virtual methods
.method public final d()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final e()LU4/j0;
    .locals 1

    iget-object v0, p0, LU4/S;->I:LU4/j0;

    return-object v0
.end method
