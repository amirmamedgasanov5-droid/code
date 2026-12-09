.class public final LX3/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LX3/c;

.field public final b:Ljava/util/HashSet;

.field public final c:Ljava/util/HashSet;


# direct methods
.method public constructor <init>(LX3/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LX3/i;->b:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LX3/i;->c:Ljava/util/HashSet;

    iput-object p1, p0, LX3/i;->a:LX3/c;

    return-void
.end method
