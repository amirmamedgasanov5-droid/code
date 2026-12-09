.class public final LR4/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR4/g;


# instance fields
.field public final a:LR4/g;

.field public final b:Z

.field public final c:LK4/c;


# direct methods
.method public constructor <init>(LR4/g;ZLK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR4/e;->a:LR4/g;

    iput-boolean p2, p0, LR4/e;->b:Z

    iput-object p3, p0, LR4/e;->c:LK4/c;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, LR4/d;

    invoke-direct {v0, p0}, LR4/d;-><init>(LR4/e;)V

    return-object v0
.end method
