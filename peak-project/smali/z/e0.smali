.class public final Lz/e0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lz/Z;

.field public final b:Lz/g0;

.field public c:Z

.field public d:Z


# direct methods
.method public constructor <init>(Lz/Z;Lz/g0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lz/e0;->c:Z

    iput-boolean v0, p0, Lz/e0;->d:Z

    iput-object p1, p0, Lz/e0;->a:Lz/Z;

    iput-object p2, p0, Lz/e0;->b:Lz/g0;

    return-void
.end method
