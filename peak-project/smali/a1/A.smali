.class public final synthetic La1/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:Ls0/V;


# direct methods
.method public constructor <init>(Ls0/V;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La1/A;->a:Ls0/V;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    instance-of v0, p1, La1/A;

    if-eqz v0, :cond_0

    iget-object v0, p0, La1/A;->a:Ls0/V;

    check-cast p1, La1/A;

    iget-object p1, p1, La1/A;->a:Ls0/V;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    :cond_0
    return v1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, La1/A;->a:Ls0/V;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final synthetic invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, La1/A;->a:Ls0/V;

    invoke-virtual {v0, p1, p2}, Ls0/V;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
