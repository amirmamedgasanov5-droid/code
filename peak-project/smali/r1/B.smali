.class public final Lr1/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LE0/o;


# instance fields
.field public final synthetic I:LK4/e;

.field public final synthetic J:LK4/c;


# direct methods
.method public constructor <init>(LK4/e;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr1/B;->I:LK4/e;

    iput-object p2, p0, Lr1/B;->J:LK4/c;

    return-void
.end method


# virtual methods
.method public final e(LE0/c;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lr1/B;->I:LK4/e;

    invoke-interface {v0, p1, p2}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
