.class public final Lv0/n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/Y;
.implements LU4/w;


# instance fields
.field public final synthetic I:Lv0/Y;

.field public final J:LB4/i;


# direct methods
.method public constructor <init>(Lv0/Y;LB4/i;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/n0;->I:Lv0/Y;

    iput-object p2, p0, Lv0/n0;->J:LB4/i;

    return-void
.end method


# virtual methods
.method public final f()LB4/i;
    .locals 1

    iget-object v0, p0, Lv0/n0;->J:LB4/i;

    return-object v0
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lv0/n0;->I:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final setValue(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lv0/n0;->I:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-void
.end method
