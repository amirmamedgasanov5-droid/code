.class public final Lk/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lk/D;

.field public final b:Lq3/i;


# direct methods
.method public constructor <init>(Lk/D;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk/o;->a:Lk/D;

    new-instance v0, Lq3/i;

    invoke-direct {v0, p1}, Lq3/i;-><init>(Lk/D;)V

    iput-object v0, p0, Lk/o;->b:Lq3/i;

    return-void
.end method
