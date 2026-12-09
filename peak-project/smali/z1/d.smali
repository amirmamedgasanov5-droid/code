.class public final synthetic Lz1/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LO0/q;

.field public final synthetic J:J


# direct methods
.method public synthetic constructor <init>(LO0/q;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz1/d;->I:LO0/q;

    iput-wide p2, p0, Lz1/d;->J:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lz1/d;->I:LO0/q;

    check-cast v0, LO0/N;

    iget-wide v1, p0, Lz1/d;->J:J

    invoke-virtual {v0, v1, v2}, LO0/N;->R(J)Landroid/graphics/Shader;

    move-result-object v0

    return-object v0
.end method
