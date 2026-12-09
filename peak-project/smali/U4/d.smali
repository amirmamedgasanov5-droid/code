.class public final LU4/d;
.super LU4/N;
.source "SourceFile"


# instance fields
.field public final R:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Ljava/lang/Thread;)V
    .locals 0

    invoke-direct {p0}, LU4/N;-><init>()V

    iput-object p1, p0, LU4/d;->R:Ljava/lang/Thread;

    return-void
.end method


# virtual methods
.method public final D()Ljava/lang/Thread;
    .locals 1

    iget-object v0, p0, LU4/d;->R:Ljava/lang/Thread;

    return-object v0
.end method
