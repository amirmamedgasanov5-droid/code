.class public final LR4/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;
.implements LL4/a;


# instance fields
.field public final synthetic I:LS4/c;


# direct methods
.method public constructor <init>(LS4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR4/l;->I:LS4/c;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    iget-object v0, p0, LR4/l;->I:LS4/c;

    new-instance v1, LS4/b;

    invoke-direct {v1, v0}, LS4/b;-><init>(LS4/c;)V

    return-object v1
.end method
