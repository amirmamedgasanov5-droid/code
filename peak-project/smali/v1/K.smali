.class public final Lv1/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv1/L;


# instance fields
.field public final I:Ljava/lang/Object;

.field public final J:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/K;->I:Ljava/lang/Object;

    iput-boolean p2, p0, Lv1/K;->J:Z

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-boolean v0, p0, Lv1/K;->J:Z

    return v0
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lv1/K;->I:Ljava/lang/Object;

    return-object v0
.end method
