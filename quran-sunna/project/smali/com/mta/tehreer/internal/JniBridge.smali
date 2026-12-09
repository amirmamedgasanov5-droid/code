.class public Lcom/mta/tehreer/internal/JniBridge;
.super Ljava/lang/Object;
.source "JniBridge.java"


# static fields
.field private static loaded:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static loadLibrary()V
    .locals 2

    .line 24
    sget-boolean v0, Lcom/mta/tehreer/internal/JniBridge;->loaded:Z

    if-nez v0, :cond_1

    .line 25
    const-class v0, Lcom/mta/tehreer/internal/JniBridge;

    monitor-enter v0

    .line 26
    :try_start_0
    sget-boolean v1, Lcom/mta/tehreer/internal/JniBridge;->loaded:Z

    if-nez v1, :cond_0

    const-string v1, "tehreerjni"

    .line 27
    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 28
    sput-boolean v1, Lcom/mta/tehreer/internal/JniBridge;->loaded:Z

    .line 30
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    return-void
.end method
