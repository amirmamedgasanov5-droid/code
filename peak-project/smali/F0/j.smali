.class public final LF0/j;
.super LF0/w;
.source "SourceFile"


# instance fields
.field public final b:LF0/d;


# direct methods
.method public constructor <init>(LF0/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LF0/j;->b:LF0/d;

    return-void
.end method


# virtual methods
.method public final d()V
    .locals 1

    iget-object v0, p0, LF0/j;->b:LF0/d;

    invoke-virtual {v0}, LF0/d;->c()V

    new-instance v0, LF0/i;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
.end method
