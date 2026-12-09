.class public final synthetic LX2/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LX2/Q;

.field public final synthetic J:C


# direct methods
.method public synthetic constructor <init>(LX2/Q;C)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/I;->I:LX2/Q;

    iput-char p2, p0, LX2/I;->J:C

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LX2/I;->I:LX2/Q;

    iget-char v1, p0, LX2/I;->J:C

    invoke-virtual {v0, v1}, LX2/Q;->b(C)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
