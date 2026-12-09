.class public final Lo1/c;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/B0;


# instance fields
.field public W:Z

.field public final X:Z

.field public Y:LK4/c;


# direct methods
.method public constructor <init>(ZZLK4/c;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-boolean p1, p0, Lo1/c;->W:Z

    iput-boolean p2, p0, Lo1/c;->X:Z

    iput-object p3, p0, Lo1/c;->Y:LK4/c;

    return-void
.end method


# virtual methods
.method public final A0()Z
    .locals 1

    iget-boolean v0, p0, Lo1/c;->W:Z

    return v0
.end method

.method public final O(Lo1/j;)V
    .locals 1

    iget-object v0, p0, Lo1/c;->Y:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final x0()Z
    .locals 1

    iget-boolean v0, p0, Lo1/c;->X:Z

    return v0
.end method
