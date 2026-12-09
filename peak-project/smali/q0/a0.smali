.class public final Lq0/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq0/j;


# instance fields
.field public final synthetic a:Lq0/Z;

.field public final synthetic b:Z


# direct methods
.method public constructor <init>(Lq0/Z;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/a0;->a:Lq0/Z;

    iput-boolean p2, p0, Lq0/a0;->b:Z

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    iget-object v0, p0, Lq0/a0;->a:Lq0/Z;

    iget-boolean v1, p0, Lq0/a0;->b:Z

    invoke-virtual {v0, v1}, Lq0/Z;->k(Z)J

    move-result-wide v0

    return-wide v0
.end method
