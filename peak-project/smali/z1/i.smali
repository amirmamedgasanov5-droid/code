.class public final Lz1/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lx/w;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lx/w;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Li2/i;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lx/w;->e()Lv0/T0;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lx/w;->I:Ljava/lang/Object;

    sput-object v0, Lz1/i;->a:Lx/w;

    return-void
.end method
