.class public final synthetic LX3/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ld4/a;


# instance fields
.field public final a:LX3/h;

.field public final b:LX3/c;


# direct methods
.method public constructor <init>(LX3/h;LX3/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX3/f;->a:LX3/h;

    iput-object p2, p0, LX3/f;->b:LX3/c;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LX3/f;->b:LX3/c;

    iget-object v1, v0, LX3/c;->d:LX3/d;

    new-instance v2, LX3/t;

    iget-object v3, p0, LX3/f;->a:LX3/h;

    invoke-direct {v2, v0, v3}, LX3/t;-><init>(LX3/c;LO3/f4;)V

    invoke-interface {v1, v2}, LX3/d;->h(LX3/t;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
