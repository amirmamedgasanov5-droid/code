.class public final Lg1/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg1/t0;


# instance fields
.field public final I:Lg1/n0;


# direct methods
.method public constructor <init>(Lg1/n0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/o0;->I:Lg1/n0;

    return-void
.end method


# virtual methods
.method public final r0()Z
    .locals 1

    iget-object v0, p0, Lg1/o0;->I:Lg1/n0;

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    return v0
.end method
