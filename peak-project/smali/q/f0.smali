.class public final Lq/f0;
.super Lq/y;
.source "SourceFile"


# static fields
.field public static final b:Lq/f0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lq/f0;

    new-instance v1, Lj4/a;

    const/16 v2, 0x13

    invoke-direct {v1, v2}, Lj4/a;-><init>(I)V

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lq/f0;->b:Lq/f0;

    return-void
.end method


# virtual methods
.method public final a(Lz/E;Lz/w;)V
    .locals 3

    invoke-super {p0, p1, p2}, Lq/y;->a(Lz/E;Lz/w;)V

    if-eqz p1, :cond_4

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v0

    sget-object v1, Lz/E;->J:Lz/c;

    invoke-interface {p1, v1}, Lz/T;->f(Lz/c;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1, v1}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sget-object v1, Lt/k;->a:Lq/p;

    const-class v2, Lt/t;

    invoke-virtual {v1, v2}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v1

    check-cast v1, Lt/t;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    goto :goto_0

    :cond_1
    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ENABLE_ZSL:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ENABLE_ZSL:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_3
    :goto_0
    new-instance p1, Lp/b;

    invoke-static {v0}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v0

    invoke-direct {p1, v0}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, p1}, Lz/w;->c(Lz/A;)V

    return-void

    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "config is not ImageCaptureConfig"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
