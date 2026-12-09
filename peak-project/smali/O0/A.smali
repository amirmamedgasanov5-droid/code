.class public final LO0/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/x0;


# instance fields
.field public final I:LO0/z;

.field public final J:LR0/c;


# direct methods
.method public constructor <init>(LO0/z;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LO0/A;->I:LO0/z;

    invoke-interface {p1}, LO0/z;->b()LR0/c;

    move-result-object p1

    iput-object p1, p0, LO0/A;->J:LR0/c;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, LO0/A;->I:LO0/z;

    iget-object v1, p0, LO0/A;->J:LR0/c;

    invoke-interface {v0, v1}, LO0/z;->a(LR0/c;)V

    return-void
.end method

.method public final b()V
    .locals 0

    return-void
.end method

.method public final e()V
    .locals 2

    iget-object v0, p0, LO0/A;->I:LO0/z;

    iget-object v1, p0, LO0/A;->J:LR0/c;

    invoke-interface {v0, v1}, LO0/z;->a(LR0/c;)V

    return-void
.end method
