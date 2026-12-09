.class public abstract Ls0/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/U0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Ls0/j;->M:Ls0/j;

    invoke-static {v0}, LP3/f5;->b(LK4/a;)Lx4/k;

    sget-object v0, Ls0/j;->N:Ls0/j;

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Ls0/r;->a:Lv0/U0;

    return-void
.end method
