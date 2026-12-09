.class public final Ls0/o;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/l;
.implements Lg1/n0;


# instance fields
.field public final Y:LW/i;

.field public final Z:Z

.field public final a0:F

.field public final b0:LO0/v;

.field public c0:Lr0/x;


# direct methods
.method public constructor <init>(LW/i;ZFLO0/v;)V
    .locals 0

    invoke-direct {p0}, Lg1/n;-><init>()V

    iput-object p1, p0, Ls0/o;->Y:LW/i;

    iput-boolean p2, p0, Ls0/o;->Z:Z

    iput p3, p0, Ls0/o;->a0:F

    iput-object p4, p0, Ls0/o;->b0:LO0/v;

    return-void
.end method


# virtual methods
.method public final V0()V
    .locals 2

    new-instance v0, Ls0/n;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ls0/n;-><init>(Ls0/o;I)V

    invoke-static {p0, v0}, Lg1/f;->t(LH0/p;LK4/a;)V

    return-void
.end method

.method public final c1()V
    .locals 2

    new-instance v0, Ls0/n;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ls0/n;-><init>(Ls0/o;I)V

    invoke-static {p0, v0}, Lg1/f;->t(LH0/p;LK4/a;)V

    return-void
.end method
