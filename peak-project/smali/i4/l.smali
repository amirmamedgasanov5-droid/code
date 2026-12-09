.class public final enum Li4/l;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Executor;


# static fields
.field public static final enum I:Li4/l;

.field public static final synthetic J:[Li4/l;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Li4/l;

    const-string v1, "INSTANCE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Li4/l;->I:Li4/l;

    filled-new-array {v0}, [Li4/l;

    move-result-object v0

    sput-object v0, Li4/l;->J:[Li4/l;

    return-void
.end method

.method public static values()[Li4/l;
    .locals 1

    sget-object v0, Li4/l;->J:[Li4/l;

    invoke-virtual {v0}, [Li4/l;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Li4/l;

    return-object v0
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .locals 1

    invoke-static {}, Li4/f;->a()Li4/f;

    move-result-object v0

    iget-object v0, v0, Li4/f;->a:LK3/d;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
