.class public abstract LM3/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()LM3/y;
    .locals 1

    new-instance v0, LM3/D;

    invoke-direct {v0, p0}, LM3/D;-><init>(LM3/y;)V

    return-object v0
.end method
