.class public final Lc/e;
.super Lb/v;
.source "SourceFile"


# instance fields
.field public final synthetic d:Lv0/Y;


# direct methods
.method public constructor <init>(Lv0/Y;Z)V
    .locals 0

    iput-object p1, p0, Lc/e;->d:Lv0/Y;

    invoke-direct {p0, p2}, Lb/v;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 1

    iget-object v0, p0, Lc/e;->d:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    return-void
.end method
