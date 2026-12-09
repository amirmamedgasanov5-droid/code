.class public final synthetic LV4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU4/G;


# instance fields
.field public final synthetic I:LV4/d;

.field public final synthetic J:LU4/u0;


# direct methods
.method public synthetic constructor <init>(LV4/d;LU4/u0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV4/c;->I:LV4/d;

    iput-object p2, p0, LV4/c;->J:LU4/u0;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, LV4/c;->I:LV4/d;

    iget-object v0, v0, LV4/d;->K:Landroid/os/Handler;

    iget-object v1, p0, LV4/c;->J:LU4/u0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
