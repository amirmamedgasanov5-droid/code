.class public final Lv0/F;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/x0;


# instance fields
.field public final I:LK4/c;

.field public J:Lv0/G;


# direct methods
.method public constructor <init>(LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/F;->I:LK4/c;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lv0/F;->J:Lv0/G;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lv0/G;->a()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lv0/F;->J:Lv0/G;

    return-void
.end method

.method public final b()V
    .locals 2

    sget-object v0, Lv0/b;->b:Lv0/H;

    iget-object v1, p0, Lv0/F;->I:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/G;

    iput-object v0, p0, Lv0/F;->J:Lv0/G;

    return-void
.end method

.method public final e()V
    .locals 0

    return-void
.end method
