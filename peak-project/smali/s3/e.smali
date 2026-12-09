.class public final Ls3/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ls3/e;


# instance fields
.field public final a:Lg4/a;

.field public final b:Landroid/os/Looper;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lg4/a;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, Lg4/a;-><init>(I)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Ls3/e;

    invoke-direct {v2, v0, v1}, Ls3/e;-><init>(Lg4/a;Landroid/os/Looper;)V

    sput-object v2, Ls3/e;->c:Ls3/e;

    return-void
.end method

.method public constructor <init>(Lg4/a;Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls3/e;->a:Lg4/a;

    iput-object p2, p0, Ls3/e;->b:Landroid/os/Looper;

    return-void
.end method
